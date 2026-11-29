package br.com.conferecar.api.domain.port.out;

import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

public interface CatalogEventPublisherPort {

    void publishVehicleCatalogUpdated(
            UUID vehicleGenerationId,
            String brandSlug,
            String generationSlug,
            List<String> updatedSections,
            UUID correlationId,
            OffsetDateTime updatedAt
    );
}
