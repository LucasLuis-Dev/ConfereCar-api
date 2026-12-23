package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

public record OwnerReview(
        UUID id,
        String authorLabel,
        String sourcePlatform,
        String sourceUrl,
        BigDecimal rating,
        String quote,
        int helpfulCount,
        OffsetDateTime createdAt
) {
}
