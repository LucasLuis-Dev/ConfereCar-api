package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;

public record VehicleSearchCriteria(
        String query,
        String brandSlug,
        BigDecimal minPrice,
        BigDecimal maxPrice,
        TransmissionType transmission,
        MaintenanceTier maintenanceTier,
        UsageProfile usageProfile,
        VehicleSortOption sort,
        int page,
        int size
) {
}
