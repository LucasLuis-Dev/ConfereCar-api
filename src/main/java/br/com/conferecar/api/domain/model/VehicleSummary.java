package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record VehicleSummary(
        UUID id,
        String brandName,
        String brandSlug,
        String modelName,
        String generationSlug,
        String displayName,
        String engineCode,
        int yearStart,
        int yearEnd,
        TransmissionType transmission,
        BigDecimal fipePriceBrl,
        String fipeReferenceMonth,
        Integer fipeReferenceYear,
        BigDecimal maintenanceBasketBrl,
        MaintenanceTier maintenanceTier,
        BigDecimal ownerRating,
        List<UsageProfile> usageProfiles,
        String thumbnailUrl
) {
}
