package br.com.conferecar.api.application.service;

import br.com.conferecar.api.domain.exception.VehicleNotFoundException;
import br.com.conferecar.api.domain.model.Brand;
import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.SitemapEntry;
import br.com.conferecar.api.domain.model.VehicleChecklist;
import br.com.conferecar.api.domain.model.VehicleDetail;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.domain.port.in.GetSitemapVehiclesUseCase;
import br.com.conferecar.api.domain.port.in.GetVehicleChecklistUseCase;
import br.com.conferecar.api.domain.port.in.GetVehicleDetailUseCase;
import br.com.conferecar.api.domain.port.in.ListBrandsUseCase;
import br.com.conferecar.api.domain.port.in.SearchVehiclesUseCase;
import br.com.conferecar.api.domain.port.out.BrandRepositoryPort;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import java.util.List;

public class CatalogQueryService implements
        ListBrandsUseCase,
        SearchVehiclesUseCase,
        GetVehicleDetailUseCase,
        GetVehicleChecklistUseCase,
        GetSitemapVehiclesUseCase {

    private final BrandRepositoryPort brandRepository;
    private final VehicleCatalogRepositoryPort catalogRepository;

    public CatalogQueryService(
            BrandRepositoryPort brandRepository,
            VehicleCatalogRepositoryPort catalogRepository
    ) {
        this.brandRepository = brandRepository;
        this.catalogRepository = catalogRepository;
    }

    @Override
    public List<Brand> listActiveBrands() {
        return brandRepository.findAllActive();
    }

    @Override
    public PageResult<VehicleSummary> search(VehicleSearchCriteria criteria) {
        return catalogRepository.search(criteria);
    }

    @Override
    public VehicleDetail getBySlugs(String brandSlug, String generationSlug) {
        return catalogRepository.findDetailBySlugs(brandSlug, generationSlug)
                .orElseThrow(() -> new VehicleNotFoundException(brandSlug, generationSlug));
    }

    @Override
    public VehicleChecklist getChecklist(String brandSlug, String generationSlug) {
        return catalogRepository.findChecklistBySlugs(brandSlug, generationSlug)
                .orElseThrow(() -> new VehicleNotFoundException(brandSlug, generationSlug));
    }

    @Override
    public List<SitemapEntry> listPublishedVehicles() {
        return catalogRepository.findAllPublishedForSitemap();
    }
}
