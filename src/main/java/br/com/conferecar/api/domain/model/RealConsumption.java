package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;

public record RealConsumption(
        BigDecimal urbanKmL,
        BigDecimal highwayKmL,
        String notes
) {
}
