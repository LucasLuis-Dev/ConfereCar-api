package br.com.conferecar.api.application.service;

import br.com.conferecar.api.domain.exception.VehicleNotFoundException;
import br.com.conferecar.api.domain.port.in.ApplyApprovedKnowledgeUseCase;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase;
import br.com.conferecar.api.domain.port.out.CatalogEventPublisherPort;
import br.com.conferecar.api.domain.port.out.ProcessedEventRepositoryPort;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

public class CatalogIngestionService implements
        ApplyApprovedKnowledgeUseCase,
        UpdateMaintenanceBasketUseCase,
        UpdateFipeReferenceUseCase {

    private final VehicleCatalogRepositoryPort catalogRepository;
    private final ProcessedEventRepositoryPort processedEventRepository;
    private final CatalogEventPublisherPort eventPublisher;

    public CatalogIngestionService(
            VehicleCatalogRepositoryPort catalogRepository,
            ProcessedEventRepositoryPort processedEventRepository,
            CatalogEventPublisherPort eventPublisher
    ) {
        this.catalogRepository = catalogRepository;
        this.processedEventRepository = processedEventRepository;
        this.eventPublisher = eventPublisher;
    }

    @Override
    public void apply(ApplyApprovedKnowledgeCommand command) {
        if (processedEventRepository.alreadyProcessed(command.eventId())) {
            return;
        }
        UUID generationId = catalogRepository.applyApprovedKnowledge(command)
                .orElseThrow(() -> new VehicleNotFoundException(command.brandSlug(), command.generationSlug()));

        processedEventRepository.markProcessed(command.eventId(), "KnowledgeApproved");
        eventPublisher.publishVehicleCatalogUpdated(
                generationId,
                command.brandSlug(),
                command.generationSlug(),
                List.of("KNOWLEDGE"),
                command.correlationId(),
                command.approvedAt() != null ? command.approvedAt() : OffsetDateTime.now()
        );
    }

    @Override
    public void update(UpdateMaintenanceBasketCommand command) {
        if (processedEventRepository.alreadyProcessed(command.eventId())) {
            return;
        }
        UUID generationId = catalogRepository.updateMaintenanceBasket(command)
                .orElseThrow(() -> new VehicleNotFoundException(command.brandSlug(), command.generationSlug()));

        processedEventRepository.markProcessed(command.eventId(), "MaintenanceBasketUpdated");
        eventPublisher.publishVehicleCatalogUpdated(
                generationId,
                command.brandSlug(),
                command.generationSlug(),
                List.of("MAINTENANCE_BASKET"),
                command.correlationId(),
                command.collectedAt() != null ? command.collectedAt() : OffsetDateTime.now()
        );
    }

    @Override
    public void update(UpdateFipeReferenceCommand command) {
        if (processedEventRepository.alreadyProcessed(command.eventId())) {
            return;
        }
        UUID generationId = catalogRepository.updateFipeReference(command)
                .orElseThrow(() -> new VehicleNotFoundException(command.brandSlug(), command.generationSlug()));

        processedEventRepository.markProcessed(command.eventId(), "FipePriceUpdated");
        eventPublisher.publishVehicleCatalogUpdated(
                generationId,
                command.brandSlug(),
                command.generationSlug(),
                List.of("FIPE"),
                command.correlationId(),
                command.updatedAt() != null ? command.updatedAt() : OffsetDateTime.now()
        );
    }
}
