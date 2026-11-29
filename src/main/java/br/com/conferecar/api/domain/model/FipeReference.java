package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.time.OffsetDateTime;

public record FipeReference(
        String fipeCode,
        String referenceMonth,
        BigDecimal fipePriceBrl,
        BigDecimal recommendedCashMinBrl,
        BigDecimal recommendedCashMaxBrl,
        OffsetDateTime updatedAt
) {
}
