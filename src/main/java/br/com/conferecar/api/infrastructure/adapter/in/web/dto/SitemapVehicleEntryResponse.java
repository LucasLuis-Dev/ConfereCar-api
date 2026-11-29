package br.com.conferecar.api.infrastructure.adapter.in.web.dto;

import java.time.OffsetDateTime;

public record SitemapVehicleEntryResponse(
        String brandSlug,
        String generationSlug,
        OffsetDateTime updatedAt
) {
}
