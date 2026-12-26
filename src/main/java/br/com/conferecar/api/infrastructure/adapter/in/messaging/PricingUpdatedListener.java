package br.com.conferecar.api.infrastructure.adapter.in.messaging;

import br.com.conferecar.api.domain.model.MaintenanceBasketItem;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase.UpdateFipeReferenceCommand;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase.UpdateMaintenanceBasketCommand;
import br.com.conferecar.api.infrastructure.adapter.in.web.CatalogCachedQueryFacade;
import br.com.conferecar.api.infrastructure.config.RabbitMqConfig;
import com.fasterxml.jackson.databind.JsonNode;
import com.fasterxml.jackson.databind.ObjectMapper;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.rabbit.annotation.RabbitListener;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
@ConditionalOnProperty(name = "conferecar.messaging.rabbit-enabled", havingValue = "true", matchIfMissing = true)
public class PricingUpdatedListener {

    private static final Logger log = LoggerFactory.getLogger(PricingUpdatedListener.class);

    private final UpdateMaintenanceBasketUseCase updateMaintenanceBasketUseCase;
    private final UpdateFipeReferenceUseCase updateFipeReferenceUseCase;
    private final CatalogCachedQueryFacade cachedQueryFacade;
    private final ObjectMapper objectMapper;

    public PricingUpdatedListener(
            UpdateMaintenanceBasketUseCase updateMaintenanceBasketUseCase,
            UpdateFipeReferenceUseCase updateFipeReferenceUseCase,
            CatalogCachedQueryFacade cachedQueryFacade,
            ObjectMapper objectMapper
    ) {
        this.updateMaintenanceBasketUseCase = updateMaintenanceBasketUseCase;
        this.updateFipeReferenceUseCase = updateFipeReferenceUseCase;
        this.cachedQueryFacade = cachedQueryFacade;
        this.objectMapper = objectMapper;
    }

    @Transactional
    @RabbitListener(queues = RabbitMqConfig.PRICING_UPDATED_QUEUE)
    public void onPricingUpdated(EventEnvelope<JsonNode> envelope) {
        String eventType = envelope.eventType();
        if ("MaintenanceBasketUpdated".equals(eventType)) {
            MaintenanceBasketUpdatedPayload payload = objectMapper.convertValue(
                    envelope.payload(), MaintenanceBasketUpdatedPayload.class
            );
            log.info("Received MaintenanceBasketUpdated eventId={} vehicle={}/{}",
                    envelope.eventId(), payload.brandSlug(), payload.generationSlug());

            List<MaintenanceBasketItem> items = payload.items() == null ? List.of() : payload.items().stream()
                    .map(i -> new MaintenanceBasketItem(
                            i.partCategory(),
                            i.partName(),
                            i.medianPriceBrl(),
                            i.sampleSize(),
                            i.trustedBrands() != null ? i.trustedBrands() : List.of()
                    ))
                    .toList();

            updateMaintenanceBasketUseCase.update(new UpdateMaintenanceBasketCommand(
                    envelope.eventId(),
                    envelope.correlationId(),
                    payload.brandSlug(),
                    payload.generationSlug(),
                    payload.totalMedianBrl(),
                    payload.maintenanceTier(),
                    payload.collectedAt(),
                    items
            ));
            cachedQueryFacade.evictVehicleDetail(payload.brandSlug(), payload.generationSlug());
        } else if ("FipePriceUpdated".equals(eventType)) {
            FipePriceUpdatedPayload payload = objectMapper.convertValue(
                    envelope.payload(), FipePriceUpdatedPayload.class
            );
            log.info("Received FipePriceUpdated eventId={} vehicle={}/{}",
                    envelope.eventId(), payload.brandSlug(), payload.generationSlug());

            updateFipeReferenceUseCase.update(new UpdateFipeReferenceCommand(
                    envelope.eventId(),
                    envelope.correlationId(),
                    payload.brandSlug(),
                    payload.generationSlug(),
                    payload.fipeCode(),
                    payload.referenceMonth(),
                    payload.referenceYear(),
                    payload.fipePriceBrl(),
                    payload.recommendedCashMinBrl(),
                    payload.recommendedCashMaxBrl(),
                    payload.updatedAt()
            ));
            cachedQueryFacade.evictVehicleDetail(payload.brandSlug(), payload.generationSlug());
        } else {
            log.warn("Ignoring unknown pricing eventType={} eventId={}", eventType, envelope.eventId());
        }
    }

    public record MaintenanceBasketUpdatedPayload(
            String generationSlug,
            String brandSlug,
            BigDecimal totalMedianBrl,
            MaintenanceTier maintenanceTier,
            OffsetDateTime collectedAt,
            List<BasketItemPayload> items
    ) {
        public record BasketItemPayload(
                String partCategory,
                String partName,
                BigDecimal medianPriceBrl,
                int sampleSize,
                List<String> trustedBrands
        ) {
        }
    }

    public record FipePriceUpdatedPayload(
            String generationSlug,
            String brandSlug,
            String fipeCode,
            String referenceMonth,
            int referenceYear,
            BigDecimal fipePriceBrl,
            BigDecimal recommendedCashMinBrl,
            BigDecimal recommendedCashMaxBrl,
            OffsetDateTime updatedAt
    ) {
    }
}
