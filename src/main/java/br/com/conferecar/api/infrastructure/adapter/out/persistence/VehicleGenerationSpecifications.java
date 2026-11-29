package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.BrandEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.FipeSnapshotEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.VehicleGenerationEntity;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.entity.VehicleModelEntity;
import jakarta.persistence.criteria.Join;
import jakarta.persistence.criteria.JoinType;
import jakarta.persistence.criteria.Predicate;
import java.util.ArrayList;
import java.util.List;
import org.springframework.data.jpa.domain.Specification;

final class VehicleGenerationSpecifications {

    private VehicleGenerationSpecifications() {
    }

    static Specification<VehicleGenerationEntity> fromCriteria(VehicleSearchCriteria criteria) {
        return (root, query, cb) -> {
            List<Predicate> predicates = new ArrayList<>();
            Join<VehicleGenerationEntity, VehicleModelEntity> modelJoin = root.join("model", JoinType.INNER);
            Join<VehicleModelEntity, BrandEntity> brandJoin = modelJoin.join("brand", JoinType.INNER);
            Join<VehicleGenerationEntity, FipeSnapshotEntity> fipeJoin = root.join("fipeSnapshot", JoinType.LEFT);

            predicates.add(cb.isTrue(root.get("published")));
            predicates.add(cb.isTrue(brandJoin.get("active")));

            if (criteria.query() != null && !criteria.query().isBlank()) {
                String pattern = "%" + criteria.query().trim().toLowerCase() + "%";
                predicates.add(cb.or(
                        cb.like(cb.lower(root.get("displayName")), pattern),
                        cb.like(cb.lower(cb.coalesce(root.get("engineCode"), "")), pattern),
                        cb.like(cb.lower(modelJoin.get("name")), pattern),
                        cb.like(cb.lower(brandJoin.get("name")), pattern)
                ));
            }
            if (criteria.brandSlug() != null && !criteria.brandSlug().isBlank()) {
                predicates.add(cb.equal(brandJoin.get("slug"), criteria.brandSlug().trim().toLowerCase()));
            }
            if (criteria.minPrice() != null) {
                predicates.add(cb.greaterThanOrEqualTo(fipeJoin.get("fipePriceBrl"), criteria.minPrice()));
            }
            if (criteria.maxPrice() != null) {
                predicates.add(cb.lessThanOrEqualTo(fipeJoin.get("fipePriceBrl"), criteria.maxPrice()));
            }
            if (criteria.transmission() != null) {
                predicates.add(cb.equal(root.get("transmission"), criteria.transmission()));
            }
            if (criteria.maintenanceTier() != null) {
                predicates.add(cb.equal(root.get("maintenanceTier"), criteria.maintenanceTier()));
            }
            if (criteria.usageProfile() != null) {
                predicates.add(cb.isTrue(cb.function(
                        "jsonb_exists",
                        Boolean.class,
                        root.get("usageProfiles"),
                        cb.literal(criteria.usageProfile().name())
                )));
            }

            return cb.and(predicates.toArray(Predicate[]::new));
        };
    }
}
