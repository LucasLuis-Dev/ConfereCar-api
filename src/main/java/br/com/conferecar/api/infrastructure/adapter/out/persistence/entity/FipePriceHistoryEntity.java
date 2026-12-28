package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import jakarta.persistence.UniqueConstraint;
import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(
        name = "fipe_price_history",
        schema = "catalog_db",
        uniqueConstraints = @UniqueConstraint(
                name = "uq_fipe_price_history_gen_month",
                columnNames = {"generation_id", "month_date"}
        )
)
public class FipePriceHistoryEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "generation_id", nullable = false)
    private VehicleGenerationEntity generation;

    @Column(name = "fipe_code", nullable = false, length = 32)
    private String fipeCode;

    @Column(name = "reference_month", nullable = false, length = 32)
    private String referenceMonth;

    @Column(name = "month_date", nullable = false)
    private LocalDate monthDate;

    @Column(name = "fipe_price_brl", nullable = false, precision = 12, scale = 2)
    private BigDecimal fipePriceBrl;

    @Column(name = "source", nullable = false, length = 24)
    private String source;

    @Column(name = "recorded_at", nullable = false)
    private OffsetDateTime recordedAt;

    protected FipePriceHistoryEntity() {
    }

    public FipePriceHistoryEntity(
            UUID id,
            VehicleGenerationEntity generation,
            String fipeCode,
            String referenceMonth,
            LocalDate monthDate,
            BigDecimal fipePriceBrl,
            String source,
            OffsetDateTime recordedAt
    ) {
        this.id = id;
        this.generation = generation;
        this.fipeCode = fipeCode;
        this.referenceMonth = referenceMonth;
        this.monthDate = monthDate;
        this.fipePriceBrl = fipePriceBrl;
        this.source = source;
        this.recordedAt = recordedAt;
    }

    public UUID getId() {
        return id;
    }

    public VehicleGenerationEntity getGeneration() {
        return generation;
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

    public LocalDate getMonthDate() {
        return monthDate;
    }

    public BigDecimal getFipePriceBrl() {
        return fipePriceBrl;
    }

    public void setFipePriceBrl(BigDecimal fipePriceBrl) {
        this.fipePriceBrl = fipePriceBrl;
    }

    public String getSource() {
        return source;
    }

    public void setSource(String source) {
        this.source = source;
    }

    public OffsetDateTime getRecordedAt() {
        return recordedAt;
    }

    public void setRecordedAt(OffsetDateTime recordedAt) {
        this.recordedAt = recordedAt;
    }
}
