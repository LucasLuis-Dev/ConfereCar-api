package br.com.conferecar.api.infrastructure.adapter.out.messaging;

import br.com.conferecar.api.domain.port.out.CatalogEventPublisherPort;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.stereotype.Component;

@Component
@ConditionalOnProperty(name = "conferecar.messaging.rabbit-enabled", havingValue = "false")
public class NoOpCatalogEventPublisher implements CatalogEventPublisherPort {

    private static final Logger log = LoggerFactory.getLogger(NoOpCatalogEventPublisher.class);

    @Override
    public void publishVehicleCatalogUpdated(
            UUID vehicleGenerationId,
            String brandSlug,
            String generationSlug,
            List<String> updatedSections,
            UUID correlationId,
            OffsetDateTime updatedAt
    ) {
        log.debug("RabbitMQ disabled; skipped VehicleCatalogUpdated for {}/{}", brandSlug, generationSlug);
    }
}
