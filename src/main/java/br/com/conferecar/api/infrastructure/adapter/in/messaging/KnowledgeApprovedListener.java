package br.com.conferecar.api.infrastructure.adapter.in.messaging;

import br.com.conferecar.api.domain.model.ChecklistCategory;
import br.com.conferecar.api.domain.model.ChecklistPriority;
import br.com.conferecar.api.domain.model.DefectSeverity;
import br.com.conferecar.api.domain.model.FuelType;
import br.com.conferecar.api.domain.model.RealConsumption;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase.ApplyApprovedKnowledgeCommand;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase.ApplyApprovedKnowledgeCommand.ChecklistEntry;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase.ApplyApprovedKnowledgeCommand.DefectEntry;
import br.com.conferecar.api.infrastructure.adapter.in.web.CatalogCachedQueryFacade;
import br.com.conferecar.api.infrastructure.config.RabbitMqConfig;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
@ConditionalOnProperty(name = "conferecar.messaging.rabbit-enabled", havingValue = "true", matchIfMissing = true)
public class KnowledgeApprovedListener {

    private static final Logger log = LoggerFactory.getLogger(KnowledgeApprovedListener.class);

    private final ApplyApprovedKnowledgeUseCase applyApprovedKnowledgeUseCase;
    private final CatalogCachedQueryFacade cachedQueryFacade;

    public KnowledgeApprovedListener(
            ApplyApprovedKnowledgeUseCase applyApprovedKnowledgeUseCase,
            CatalogCachedQueryFacade cachedQueryFacade
    ) {
        this.applyApprovedKnowledgeUseCase = applyApprovedKnowledgeUseCase;
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @Transactional
    @RabbitListener(queues = RabbitMqConfig.KNOWLEDGE_APPROVED_QUEUE)
    public void onKnowledgeApproved(EventEnvelope<KnowledgeApprovedPayload> envelope) {
        KnowledgeApprovedPayload payload = envelope.payload();
        log.info("Received KnowledgeApproved eventId={} vehicle={}/{}",
                envelope.eventId(), payload.brandSlug(), payload.generationSlug());

        RealConsumption consumption = payload.realConsumption() != null
                ? new RealConsumption(
                        payload.realConsumption().urbanKmL(),
                        payload.realConsumption().highwayKmL(),
                        null
                )
                : null;

        List<DefectEntry> defects = payload.chronicDefects() == null ? List.of() : payload.chronicDefects().stream()
                .map(d -> new DefectEntry(
                        d.title(),
                        d.description(),
                        d.severity(),
                        d.recurrenceScore(),
                        d.estimatedRepairCostBrl(),
                        d.sourceCount()
                ))
                .toList();

        List<ChecklistEntry> checklist = payload.checklistItems() == null ? List.of() : payload.checklistItems().stream()
                .map(c -> new ChecklistEntry(
                        c.category(),
                        c.title(),
                        c.inspectionInstruction(),
                        c.priority()
                ))
                .toList();

        applyApprovedKnowledgeUseCase.apply(new ApplyApprovedKnowledgeCommand(
                envelope.eventId(),
                envelope.correlationId(),
                payload.brandSlug(),
                payload.generationSlug(),
                payload.pros() != null ? payload.pros() : List.of(),
                payload.cons() != null ? payload.cons() : List.of(),
                consumption,
                defects,
                checklist,
                payload.approvedAt()
        ));

        cachedQueryFacade.evictVehicleDetail(payload.brandSlug(), payload.generationSlug());
    }

    public record KnowledgeApprovedPayload(
            String generationSlug,
            String brandSlug,
            UUID draftId,
            String approvedBy,
            OffsetDateTime approvedAt,
            List<String> pros,
            List<String> cons,
            RealConsumptionPayload realConsumption,
            List<DefectPayload> chronicDefects,
            List<ChecklistPayload> checklistItems
    ) {
        public record RealConsumptionPayload(BigDecimal urbanKmL, BigDecimal highwayKmL, FuelType fuelType) {
        }

        public record DefectPayload(
                String title,
                String description,
                DefectSeverity severity,
                double recurrenceScore,
                BigDecimal estimatedRepairCostBrl,
                int sourceCount
        ) {
        }

        public record ChecklistPayload(
                ChecklistCategory category,
                String title,
                String inspectionInstruction,
                ChecklistPriority priority
        ) {
        }
    }
}
