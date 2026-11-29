package br.com.conferecar.api.domain.port.out;

import br.com.conferecar.api.domain.model.Brand;
import java.util.List;

public interface BrandRepositoryPort {
    List<Brand> findAllActive();
}
