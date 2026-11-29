package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;

public record MaintenanceBasket(
        BigDecimal totalMedianBrl,
        OffsetDateTime collectedAt,
        boolean staleData,
        List<MaintenanceBasketItem> items
) {
}
