package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;

public record VehicleCardSummaryResponse(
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
