package br.com.conferecar.api.infrastructure.adapter.out.persistence;

import br.com.conferecar.api.domain.model.Brand;
import br.com.conferecar.api.domain.port.out.BrandRepositoryPort;
import br.com.conferecar.api.infrastructure.adapter.out.persistence.repository.BrandJpaRepository;
import java.util.List;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
public class BrandPersistenceAdapter implements BrandRepositoryPort {

    private final BrandJpaRepository brandRepository;

    public BrandPersistenceAdapter(BrandJpaRepository brandRepository) {
        this.brandRepository = brandRepository;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Brand> findAllActive() {
        return brandRepository.findAllActiveWithCounts().stream()
                .map(p -> new Brand(p.getId(), p.getName(), p.getSlug(), p.getLogoUrl(), p.getVehicleCount()))
                .toList();
    }
}
