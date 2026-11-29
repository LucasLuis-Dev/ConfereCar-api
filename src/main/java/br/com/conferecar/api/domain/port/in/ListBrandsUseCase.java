package br.com.conferecar.api.domain.port.in;

import br.com.conferecar.api.domain.model.Brand;
import java.util.List;

public interface ListBrandsUseCase {
    List<Brand> listActiveBrands();
}
