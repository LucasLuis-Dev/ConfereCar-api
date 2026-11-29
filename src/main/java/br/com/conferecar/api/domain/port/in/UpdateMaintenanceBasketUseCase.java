package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.MaintenanceBasketItem;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;

public interface UpdateMaintenanceBasketUseCase {

    void update(UpdateMaintenanceBasketCommand command);

    record UpdateMaintenanceBasketCommand(
            UUID eventId,
            UUID correlationId,
            String brandSlug,
            String generationSlug,
            BigDecimal totalMedianBrl,
            MaintenanceTier maintenanceTier,
            OffsetDateTime collectedAt,
            List<MaintenanceBasketItem> items
    ) {
    }
}
