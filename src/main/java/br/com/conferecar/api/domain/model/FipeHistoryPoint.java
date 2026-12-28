package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;
import java.time.LocalDate;

public record FipeHistoryPoint(
        String referenceMonth,
        LocalDate monthDate,
        BigDecimal fipePriceBrl,
        String source
) {
}
