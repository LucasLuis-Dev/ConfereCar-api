package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import br.com.conferecar.api.domain.model.FuelType;
import br.com.conferecar.api.domain.model.TimingType;
import java.math.BigDecimal;
import java.util.List;

public final class CatalogJsonPayloads {

    private CatalogJsonPayloads() {
    }

    public record SpecsJson(
            Integer displacementCc,
            Integer powerHp,
            BigDecimal torqueKgfm,
            FuelType fuelType,
            TimingType timingType,
            Integer trunkCapacityLiters
    ) {
    }

    public record ProsConsJson(
            List<String> pros,
            List<String> cons
    ) {
    }

    public record ConsumptionJson(
            BigDecimal urbanKmL,
            BigDecimal highwayKmL,
            String notes
    ) {
    }

    public record BasketItemJson(
            String partCategory,
            String partName,
            BigDecimal medianPriceBrl,
            int sampleSize,
            List<String> trustedBrands
    ) {
    }
}
