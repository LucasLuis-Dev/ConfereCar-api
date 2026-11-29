package br.com.conferecar.api.domain.model;

import java.math.BigDecimal;

public record TechnicalSpecs(
        Integer displacementCc,
        Integer powerHp,
        BigDecimal torqueKgfm,
        FuelType fuelType,
        TimingType timingType,
        Integer trunkCapacityLiters
) {
}
