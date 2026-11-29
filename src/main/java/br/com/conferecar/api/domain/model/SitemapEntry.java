package br.com.conferecar.api.domain.model;

import java.time.OffsetDateTime;

public record SitemapEntry(
        String brandSlug,
        String generationSlug,
        OffsetDateTime updatedAt
) {
}
