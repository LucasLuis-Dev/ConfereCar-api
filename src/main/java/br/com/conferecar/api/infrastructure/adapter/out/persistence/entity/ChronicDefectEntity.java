package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import br.com.conferecar.api.domain.model.DefectSeverity;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.util.UUID;

@Entity
@Table(name = "chronic_defects", schema = "catalog_db")
public class ChronicDefectEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "generation_id", nullable = false)
    private VehicleGenerationEntity generation;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(nullable = false, columnDefinition = "text")
    private String description;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 16)
    private DefectSeverity severity;

    @Column(name = "recurrence_score", nullable = false)
    private double recurrenceScore;

    @Column(name = "estimated_repair_cost_brl", precision = 12, scale = 2)
    private BigDecimal estimatedRepairCostBrl;

    @Column(name = "source_count", nullable = false)
    private int sourceCount;

    protected ChronicDefectEntity() {
    }

    public ChronicDefectEntity(
            UUID id,
            VehicleGenerationEntity generation,
            String title,
            String description,
            DefectSeverity severity,
            double recurrenceScore,
            BigDecimal estimatedRepairCostBrl,
            int sourceCount
    ) {
        this.id = id;
        this.generation = generation;
        this.title = title;
        this.description = description;
        this.severity = severity;
        this.recurrenceScore = recurrenceScore;
        this.estimatedRepairCostBrl = estimatedRepairCostBrl;
        this.sourceCount = sourceCount;
    }

    public UUID getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getDescription() {
        return description;
    }

    public DefectSeverity getSeverity() {
        return severity;
    }

    public double getRecurrenceScore() {
        return recurrenceScore;
    }

    public BigDecimal getEstimatedRepairCostBrl() {
        return estimatedRepairCostBrl;
    }

    public int getSourceCount() {
        return sourceCount;
    }
}
