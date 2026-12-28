package br.com.conferecar.api.infrastructure.adapter.out.persistence.repository;

import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.VehicleGenerationEntity;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.JpaSpecificationExecutor;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;

public interface VehicleGenerationJpaRepository extends
        JpaRepository<VehicleGenerationEntity, UUID>,
        JpaSpecificationExecutor<VehicleGenerationEntity> {

    @Override
    @EntityGraph(attributePaths = {"model", "model.brand", "maintenanceBasket", "fipeSnapshot"})
    Page<VehicleGenerationEntity> findAll(Specification<VehicleGenerationEntity> spec, Pageable pageable);

    @Query("""
            SELECT g FROM VehicleGenerationEntity g
            JOIN FETCH g.model m
            JOIN FETCH m.brand b
            LEFT JOIN FETCH g.maintenanceBasket
            LEFT JOIN FETCH g.fipeSnapshot
            WHERE b.slug = :brandSlug AND g.slug = :generationSlug AND g.published = true
            """)
    Optional<VehicleGenerationEntity> findPublishedBySlugs(
            @Param("brandSlug") String brandSlug,
            @Param("generationSlug") String generationSlug
    );

    @Query("""
            SELECT g FROM VehicleGenerationEntity g
            JOIN FETCH g.model m
            JOIN FETCH m.brand b
            LEFT JOIN FETCH g.maintenanceBasket
            LEFT JOIN FETCH g.fipeSnapshot
            WHERE b.slug = :brandSlug AND g.slug = :generationSlug
            """)
    Optional<VehicleGenerationEntity> findAnyBySlugs(
            @Param("brandSlug") String brandSlug,
            @Param("generationSlug") String generationSlug
    );

    @Query("""
            SELECT b.slug AS brandSlug, g.slug AS generationSlug, g.updatedAt AS updatedAt
            FROM VehicleGenerationEntity g
            JOIN g.model m
            JOIN m.brand b
            WHERE g.published = true AND b.active = true
            ORDER BY b.slug ASC, g.slug ASC
            """)
    List<SitemapProjection> findAllPublishedForSitemap();

    @Query("""
            SELECT g FROM VehicleGenerationEntity g
            JOIN FETCH g.model m
            JOIN FETCH m.brand b
            LEFT JOIN FETCH g.maintenanceBasket
            LEFT JOIN FETCH g.fipeSnapshot
            WHERE g.published = true AND b.active = true
            ORDER BY g.popularityScore DESC, b.slug ASC, g.slug ASC
            """)
    List<VehicleGenerationEntity> findAllPublishedWithPricing();

    interface SitemapProjection {
        String getBrandSlug();
        String getGenerationSlug();
        OffsetDateTime getUpdatedAt();
    }
}
