package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.BasketItemJson;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.MapsId;
import jakarta.persistence.OneToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "maintenance_basket_snapshots", schema = "catalog_db")
public class MaintenanceBasketSnapshotEntity {

    @Id
    @Column(name = "generation_id")
    private UUID generationId;

    @OneToOne(fetch = FetchType.LAZY)
    @MapsId
    @JoinColumn(name = "generation_id")
    private VehicleGenerationEntity generation;

    @Column(name = "total_median_brl", nullable = false, precision = 12, scale = 2)
    private BigDecimal totalMedianBrl;

    @Enumerated(EnumType.STRING)
    @Column(name = "maintenance_tier", nullable = false, length = 16)
    private MaintenanceTier maintenanceTier;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "items_json", nullable = false, columnDefinition = "jsonb")
    private List<BasketItemJson> items;

    @Column(name = "collected_at", nullable = false)
    private OffsetDateTime collectedAt;

    protected MaintenanceBasketSnapshotEntity() {
    }

    public MaintenanceBasketSnapshotEntity(
            VehicleGenerationEntity generation,
            BigDecimal totalMedianBrl,
            MaintenanceTier maintenanceTier,
            List<BasketItemJson> items,
            OffsetDateTime collectedAt
    ) {
        this.generation = generation;
        this.totalMedianBrl = totalMedianBrl;
        this.maintenanceTier = maintenanceTier;
        this.items = items;
        this.collectedAt = collectedAt;
    }

    public UUID getGenerationId() {
        return generationId;
    }

    public BigDecimal getTotalMedianBrl() {
        return totalMedianBrl;
    }

    public void setTotalMedianBrl(BigDecimal totalMedianBrl) {
        this.totalMedianBrl = totalMedianBrl;
    }

    public MaintenanceTier getMaintenanceTier() {
        return maintenanceTier;
    }

    public void setMaintenanceTier(MaintenanceTier maintenanceTier) {
        this.maintenanceTier = maintenanceTier;
    }

    public List<BasketItemJson> getItems() {
        return items;
    }

    public void setItems(List<BasketItemJson> items) {
        this.items = items;
    }

    public OffsetDateTime getCollectedAt() {
        return collectedAt;
    }

    public void setCollectedAt(OffsetDateTime collectedAt) {
        this.collectedAt = collectedAt;
    }
}
