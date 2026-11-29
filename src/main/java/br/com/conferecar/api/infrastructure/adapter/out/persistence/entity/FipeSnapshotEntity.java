package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "fipe_snapshots", schema = "catalog_db")
public class FipeSnapshotEntity {

    @Id
    @Column(name = "generation_id")
    private UUID generationId;

    @OneToOne(fetch = FetchType.LAZY)
    @MapsId
    @JoinColumn(name = "generation_id")
    private VehicleGenerationEntity generation;

    @Column(name = "fipe_code", nullable = false, length = 32)
    private String fipeCode;

    @Column(name = "reference_month", nullable = false, length = 16)
    private String referenceMonth;

    @Column(name = "reference_year", nullable = false)
    private int referenceYear;

    @Column(name = "fipe_price_brl", nullable = false, precision = 12, scale = 2)
    private BigDecimal fipePriceBrl;

    @Column(name = "recommended_cash_min_brl", nullable = false, precision = 12, scale = 2)
    private BigDecimal recommendedCashMinBrl;

    @Column(name = "recommended_cash_max_brl", nullable = false, precision = 12, scale = 2)
    private BigDecimal recommendedCashMaxBrl;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;

    protected FipeSnapshotEntity() {
    }

    public FipeSnapshotEntity(
            VehicleGenerationEntity generation,
            String fipeCode,
            String referenceMonth,
            int referenceYear,
            BigDecimal fipePriceBrl,
            BigDecimal recommendedCashMinBrl,
            BigDecimal recommendedCashMaxBrl,
            OffsetDateTime updatedAt
    ) {
        this.generation = generation;
        this.fipeCode = fipeCode;
        this.referenceMonth = referenceMonth;
        this.referenceYear = referenceYear;
        this.fipePriceBrl = fipePriceBrl;
        this.recommendedCashMinBrl = recommendedCashMinBrl;
        this.recommendedCashMaxBrl = recommendedCashMaxBrl;
        this.updatedAt = updatedAt;
    }

    public UUID getGenerationId() {
        return generationId;
    }

    public String getFipeCode() {
        return fipeCode;
    }

    public void setFipeCode(String fipeCode) {
        this.fipeCode = fipeCode;
    }

    public String getReferenceMonth() {
        return referenceMonth;
    }

    public void setReferenceMonth(String referenceMonth) {
        this.referenceMonth = referenceMonth;
    }

    public int getReferenceYear() {
        return referenceYear;
    }

    public void setReferenceYear(int referenceYear) {
        this.referenceYear = referenceYear;
    }

    public BigDecimal getFipePriceBrl() {
        return fipePriceBrl;
    }

    public void setFipePriceBrl(BigDecimal fipePriceBrl) {
        this.fipePriceBrl = fipePriceBrl;
    }

    public BigDecimal getRecommendedCashMinBrl() {
        return recommendedCashMinBrl;
    }

    public void setRecommendedCashMinBrl(BigDecimal recommendedCashMinBrl) {
        this.recommendedCashMinBrl = recommendedCashMinBrl;
    }

    public BigDecimal getRecommendedCashMaxBrl() {
        return recommendedCashMaxBrl;
    }

    public void setRecommendedCashMaxBrl(BigDecimal recommendedCashMaxBrl) {
        this.recommendedCashMaxBrl = recommendedCashMaxBrl;
    }

    public OffsetDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(OffsetDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }
}
