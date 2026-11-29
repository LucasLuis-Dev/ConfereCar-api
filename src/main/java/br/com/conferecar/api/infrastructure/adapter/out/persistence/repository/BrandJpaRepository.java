package br.com.conferecar.api.infrastructure.adapter.out.persistence.repository;

import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.BrandEntity;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface BrandJpaRepository extends JpaRepository<BrandEntity, UUID> {

    @Query("""
            SELECT b.id AS id, b.name AS name, b.slug AS slug, b.logoUrl AS logoUrl, COUNT(g.id) AS vehicleCount
            FROM BrandEntity b
            LEFT JOIN VehicleModelEntity m ON m.brand.id = b.id
            LEFT JOIN VehicleGenerationEntity g ON g.model.id = m.id AND g.published = true
            WHERE b.active = true
            GROUP BY b.id, b.name, b.slug, b.logoUrl
            ORDER BY b.name ASC
            """)
    List<BrandSummaryProjection> findAllActiveWithCounts();

    interface BrandSummaryProjection {
        UUID getId();
        String getName();
        String getSlug();
        String getLogoUrl();
        long getVehicleCount();
    }
}
