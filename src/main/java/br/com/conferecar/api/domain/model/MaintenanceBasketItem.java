package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.util.List;

public record MaintenanceBasketItem(
        String partCategory,
        String partName,
        BigDecimal medianPriceBrl,
        int sampleSize,
        List<String> trustedBrands
) {
}
