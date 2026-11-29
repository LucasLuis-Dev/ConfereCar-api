package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import java.util.UUID;

public record BrandSummaryResponse(
        UUID id,
        String name,
        String slug,
        String logoUrl,
        long vehicleCount
) {
}
