package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.ConsumptionJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.ProsConsJson;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.CatalogJsonPayloads.SpecsJson;
import jakarta.persistence.CascadeType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OneToOne;
import jakarta.persistence.OrderBy;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.UUID;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

@Entity
@Table(name = "vehicle_generations", schema = "catalog_db")
public class VehicleGenerationEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "model_id", nullable = false)
    private VehicleModelEntity model;

    @Column(nullable = false, unique = true, length = 180)
    private String slug;

    @Column(name = "display_name", nullable = false, length = 200)
    private String displayName;

    @Column(name = "engine_code", length = 80)
    private String engineCode;

    @Column(name = "year_start", nullable = false)
    private int yearStart;

    @Column(name = "year_end", nullable = false)
    private int yearEnd;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false, length = 32)
    private TransmissionType transmission;

    @Enumerated(EnumType.STRING)
    @Column(name = "maintenance_tier", nullable = false, length = 16)
    private MaintenanceTier maintenanceTier;

    @Column(name = "popularity_score", nullable = false)
    private int popularityScore;

    @Column(name = "thumbnail_url", length = 512)
    private String thumbnailUrl;

    @Column(name = "owner_rating", precision = 3, scale = 1)
    private BigDecimal ownerRating;

    @Column(name = "review_consensus", columnDefinition = "text")
    private String reviewConsensus;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "specs_json", columnDefinition = "jsonb")
    private SpecsJson specs;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "pros_cons_json", columnDefinition = "jsonb")
    private ProsConsJson prosCons;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "consumption_json", columnDefinition = "jsonb")
    private ConsumptionJson consumption;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "usage_profiles_json", columnDefinition = "jsonb")
    private List<UsageProfile> usageProfiles;

    @Column(nullable = false)
    private boolean published;

    @Column(name = "updated_at", nullable = false)
    private OffsetDateTime updatedAt;

    @OneToMany(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("recurrenceScore DESC")
    private List<ChronicDefectEntity> chronicDefects = new ArrayList<>();

    @OneToMany(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("displayOrder ASC")
    private List<ChecklistItemEntity> checklistItems = new ArrayList<>();

    @OneToMany(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("helpfulCount DESC")
    private List<OwnerReviewEntity> ownerReviews = new ArrayList<>();

    @OneToMany(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    @OrderBy("displayOrder ASC")
    private List<ReviewVideoEntity> reviewVideos = new ArrayList<>();

    @OneToOne(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    private MaintenanceBasketSnapshotEntity maintenanceBasket;

    @OneToOne(mappedBy = "generation", cascade = CascadeType.ALL, orphanRemoval = true)
    private FipeSnapshotEntity fipeSnapshot;

    protected VehicleGenerationEntity() {
    }

    public UUID getId() {
        return id;
    }

    public VehicleModelEntity getModel() {
        return model;
    }

    public String getSlug() {
        return slug;
    }

    public String getDisplayName() {
        return displayName;
    }

    public String getEngineCode() {
        return engineCode;
    }

    public int getYearStart() {
        return yearStart;
    }

    public int getYearEnd() {
        return yearEnd;
    }

    public TransmissionType getTransmission() {
        return transmission;
    }

    public MaintenanceTier getMaintenanceTier() {
        return maintenanceTier;
    }

    public void setMaintenanceTier(MaintenanceTier maintenanceTier) {
        this.maintenanceTier = maintenanceTier;
    }

    public int getPopularityScore() {
        return popularityScore;
    }

    public String getThumbnailUrl() {
        return thumbnailUrl;
    }

    public BigDecimal getOwnerRating() {
        return ownerRating;
    }

    public String getReviewConsensus() {
        return reviewConsensus;
    }

    public List<OwnerReviewEntity> getOwnerReviews() {
        return ownerReviews;
    }

    public List<ReviewVideoEntity> getReviewVideos() {
        return reviewVideos;
    }

    public SpecsJson getSpecs() {
        return specs;
    }

    public ProsConsJson getProsCons() {
        return prosCons;
    }

    public void setProsCons(ProsConsJson prosCons) {
        this.prosCons = prosCons;
    }

    public ConsumptionJson getConsumption() {
        return consumption;
    }

    public void setConsumption(ConsumptionJson consumption) {
        this.consumption = consumption;
    }

    public List<UsageProfile> getUsageProfiles() {
        return usageProfiles;
    }

    public boolean isPublished() {
        return published;
    }

    public OffsetDateTime getUpdatedAt() {
        return updatedAt;
    }

    public void setUpdatedAt(OffsetDateTime updatedAt) {
        this.updatedAt = updatedAt;
    }

    public List<ChronicDefectEntity> getChronicDefects() {
        return chronicDefects;
    }

    public List<ChecklistItemEntity> getChecklistItems() {
        return checklistItems;
    }

    public MaintenanceBasketSnapshotEntity getMaintenanceBasket() {
        return maintenanceBasket;
    }

    public void setMaintenanceBasket(MaintenanceBasketSnapshotEntity maintenanceBasket) {
        this.maintenanceBasket = maintenanceBasket;
    }

    public FipeSnapshotEntity getFipeSnapshot() {
        return fipeSnapshot;
    }

    public void setFipeSnapshot(FipeSnapshotEntity fipeSnapshot) {
        this.fipeSnapshot = fipeSnapshot;
    }
}
