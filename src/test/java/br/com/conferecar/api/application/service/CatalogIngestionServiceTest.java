package br.com.conferecar.api.application.service;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import br.com.conferecar.api.domain.model.MaintenanceBasketItem;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase.UpdateMaintenanceBasketCommand;
import br.com.conferecar.api.domain.port.out.CatalogEventPublisherPort;
import br.com.conferecar.api.domain.port.out.ProcessedEventRepositoryPort;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class CatalogIngestionServiceTest {

    private VehicleCatalogRepositoryPort catalogRepository;
    private ProcessedEventRepositoryPort processedEventRepository;
    private CatalogEventPublisherPort eventPublisher;
    private CatalogIngestionService service;

    @BeforeEach
    void setUp() {
        catalogRepository = mock(VehicleCatalogRepositoryPort.class);
        processedEventRepository = mock(ProcessedEventRepositoryPort.class);
        eventPublisher = mock(CatalogEventPublisherPort.class);
        service = new CatalogIngestionService(catalogRepository, processedEventRepository, eventPublisher);
    }

    @Test
    void shouldSkipDuplicateEventIdempotently() {
        UUID eventId = UUID.randomUUID();
        when(processedEventRepository.alreadyProcessed(eventId)).thenReturn(true);

        UpdateMaintenanceBasketCommand cmd = new UpdateMaintenanceBasketCommand(
                eventId,
                UUID.randomUUID(),
                "renault",
                "sandero-1-0-16v-2012",
                new BigDecimal("2480.50"),
                MaintenanceTier.LOW,
                OffsetDateTime.now(),
                List.of()
        );

        service.update(cmd);

        verify(catalogRepository, never()).updateMaintenanceBasket(any());
        verify(processedEventRepository, never()).markProcessed(any(), any());
        verify(eventPublisher, never()).publishVehicleCatalogUpdated(any(), any(), any(), any(), any(), any());
    }

    @Test
    void shouldUpdateBasketMarkProcessedAndPublishCatalogEvent() {
        UUID eventId = UUID.randomUUID();
        UUID correlationId = UUID.randomUUID();
        UUID generationId = UUID.randomUUID();
        OffsetDateTime collectedAt = OffsetDateTime.now();

        UpdateMaintenanceBasketCommand cmd = new UpdateMaintenanceBasketCommand(
                eventId,
                correlationId,
                "renault",
                "sandero-1-0-16v-2012",
                new BigDecimal("2480.50"),
                MaintenanceTier.LOW,
                collectedAt,
                List.of(new MaintenanceBasketItem("FILTROS", "Kit filtros", new BigDecimal("165.00"), 12, List.of("Mann")))
        );

        when(processedEventRepository.alreadyProcessed(eventId)).thenReturn(false);
        when(catalogRepository.updateMaintenanceBasket(cmd)).thenReturn(Optional.of(generationId));

        service.update(cmd);

        verify(processedEventRepository).markProcessed(eventId, "MaintenanceBasketUpdated");
        verify(eventPublisher).publishVehicleCatalogUpdated(
                eq(generationId),
                eq("renault"),
                eq("sandero-1-0-16v-2012"),
                eq(List.of("MAINTENANCE_BASKET")),
                eq(correlationId),
                eq(collectedAt)
        );
    }
}
