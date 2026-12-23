package br.com.conferecar.api.infrastructure.adapter.out.persistence.entity;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.UUID;

@Entity
@Table(name = "owner_reviews", schema = "catalog_db")
public class OwnerReviewEntity {

    @Id
    private UUID id;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "generation_id", nullable = false)
    private VehicleGenerationEntity generation;

    @Column(name = "author_label", nullable = false, length = 120)
    private String authorLabel;

    @Column(name = "source_platform", nullable = false, length = 40)
    private String sourcePlatform;

    @Column(name = "source_url", length = 512)
    private String sourceUrl;

    @Column(nullable = false, precision = 3, scale = 1)
    private BigDecimal rating;

    @Column(nullable = false, columnDefinition = "text")
    private String quote;

    @Column(name = "helpful_count", nullable = false)
    private int helpfulCount;

    @Column(name = "created_at", nullable = false)
    private OffsetDateTime createdAt;

    protected OwnerReviewEntity() {
    }

    public UUID getId() {
        return id;
    }

    public String getAuthorLabel() {
        return authorLabel;
    }

    public String getSourcePlatform() {
        return sourcePlatform;
    }

    public String getSourceUrl() {
        return sourceUrl;
    }

    public BigDecimal getRating() {
        return rating;
    }

    public String getQuote() {
        return quote;
    }

    public int getHelpfulCount() {
        return helpfulCount;
    }

    public OffsetDateTime getCreatedAt() {
        return createdAt;
    }
}
