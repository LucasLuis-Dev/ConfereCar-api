package br.com.conferecar.api.infrastructure.adapter.out.messaging;

import br.com.conferecar.api.domain.port.out.CatalogEventPublisherPort;
import br.com.conferecar.api.infrastructure.adapter.in.messaging.EventEnvelope;
import br.com.conferecar.api.infrastructure.config.RabbitMqConfig;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.amqp.rabbit.core.RabbitTemplate;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

@Component
@ConditionalOnProperty(name = "conferecar.messaging.rabbit-enabled", havingValue = "true", matchIfMissing = true)
public class RabbitCatalogEventPublisher implements CatalogEventPublisherPort {

    private static final Logger log = LoggerFactory.getLogger(RabbitCatalogEventPublisher.class);

    private final RabbitTemplate rabbitTemplate;

    public RabbitCatalogEventPublisher(RabbitTemplate rabbitTemplate) {
        this.rabbitTemplate = rabbitTemplate;
    }

    @Override
    public void publishVehicleCatalogUpdated(
            UUID vehicleGenerationId,
            String brandSlug,
            String generationSlug,
            List<String> updatedSections,
            UUID correlationId,
            OffsetDateTime updatedAt
    ) {
        EventEnvelope<VehicleCatalogUpdatedPayload> event = new EventEnvelope<>(
                UUID.randomUUID(),
                "VehicleCatalogUpdated",
                OffsetDateTime.now(),
                "1.0",
                correlationId != null ? correlationId : UUID.randomUUID(),
                new VehicleCatalogUpdatedPayload(
                        vehicleGenerationId,
                        brandSlug,
                        generationSlug,
                        updatedSections,
                        updatedAt
                )
        );
        rabbitTemplate.convertAndSend(
                RabbitMqConfig.EVENTS_EXCHANGE,
                RabbitMqConfig.CATALOG_VEHICLE_UPDATED_ROUTING_KEY,
                event
        );
        log.debug("Published VehicleCatalogUpdated eventId={} vehicle={}/{}", event.eventId(), brandSlug, generationSlug);
    }

    public record VehicleCatalogUpdatedPayload(
            UUID vehicleGenerationId,
            String brandSlug,
            String generationSlug,
            List<String> updatedSections,
            OffsetDateTime updatedAt
    ) {
    }
}
