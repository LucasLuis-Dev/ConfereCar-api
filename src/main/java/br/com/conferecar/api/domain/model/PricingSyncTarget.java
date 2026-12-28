package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record PricingSyncTarget(
        UUID generationId,
        String brandSlug,
        String brandName,
        String modelName,
        String generationSlug,
        String displayName,
        int yearStart,
        int yearEnd,
        String fipeCode,
        Integer fipeReferenceYear,
        BigDecimal fipePriceBrl,
        List<String> basketPartCategories
) {
}
