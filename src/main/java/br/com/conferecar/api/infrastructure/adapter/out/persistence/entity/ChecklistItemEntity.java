package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import br.com.conferecar.api.domain.model.ChecklistCategory;
import br.com.conferecar.api.domain.model.ChecklistPriority;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.util.UUID;

@Entity
@Table(name = "checklist_items", schema = "catalog_db")
public class ChecklistItemEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "generation_id", nullable = false)
    private VehicleGenerationEntity generation;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 32)
    private ChecklistCategory category;

    @Column(nullable = false, length = 200)
    private String title;

    @Column(name = "inspection_instruction", nullable = false, columnDefinition = "text")
    private String inspectionInstruction;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 16)
    private ChecklistPriority priority;

    @Column(name = "display_order", nullable = false)
    private int displayOrder;

    protected ChecklistItemEntity() {
    }

    public ChecklistItemEntity(
            UUID id,
            VehicleGenerationEntity generation,
            ChecklistCategory category,
            String title,
            String inspectionInstruction,
            ChecklistPriority priority,
            int displayOrder
    ) {
        this.id = id;
        this.generation = generation;
        this.category = category;
        this.title = title;
        this.inspectionInstruction = inspectionInstruction;
        this.priority = priority;
        this.displayOrder = displayOrder;
    }

    public UUID getId() {
        return id;
    }

    public ChecklistCategory getCategory() {
        return category;
    }

    public String getTitle() {
        return title;
    }

    public String getInspectionInstruction() {
        return inspectionInstruction;
    }

    public ChecklistPriority getPriority() {
        return priority;
    }

    public int getDisplayOrder() {
        return displayOrder;
    }
}
