package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.port.in.GetSitemapVehiclesUseCase;
import br.com.conferecar.api.domain.port.in.GetVehicleDetailUseCase;
import br.com.conferecar.api.domain.port.in.ListBrandsUseCase;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.SitemapVehicleEntryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import br.com.conferecar.api.infrastructure.config.CacheConfig;
import java.util.List;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.stereotype.Service;

@Service
public class CatalogCachedQueryFacade {

    private final ListBrandsUseCase listBrandsUseCase;
    private final GetVehicleDetailUseCase getVehicleDetailUseCase;
    private final GetSitemapVehiclesUseCase getSitemapVehiclesUseCase;
    private final WebCatalogMapper mapper;

    public CatalogCachedQueryFacade(
            ListBrandsUseCase listBrandsUseCase,
            GetVehicleDetailUseCase getVehicleDetailUseCase,
            GetSitemapVehiclesUseCase getSitemapVehiclesUseCase,
            WebCatalogMapper mapper
    ) {
        this.listBrandsUseCase = listBrandsUseCase;
        this.getVehicleDetailUseCase = getVehicleDetailUseCase;
        this.getSitemapVehiclesUseCase = getSitemapVehiclesUseCase;
        this.mapper = mapper;
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_BRANDS, key = "'active'")
    public List<BrandSummaryResponse> listActiveBrands() {
        return listBrandsUseCase.listActiveBrands().stream()
                .map(mapper::toResponse)
                .toList();
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_VEHICLE_DETAIL, key = "#brandSlug + ':' + #generationSlug")
    public VehicleDetailResponse getVehicleDetail(String brandSlug, String generationSlug) {
        return mapper.toResponse(getVehicleDetailUseCase.getBySlugs(brandSlug, generationSlug));
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_SITEMAP, key = "'all'")
    public List<SitemapVehicleEntryResponse> getSitemapVehicles() {
        return getSitemapVehiclesUseCase.listPublishedVehicles().stream()
                .map(mapper::toResponse)
                .toList();
    }

    @CacheEvict(cacheNames = CacheConfig.CACHE_VEHICLE_DETAIL, key = "#brandSlug + ':' + #generationSlug")
    public void evictVehicleDetail(String brandSlug, String generationSlug) {
        // Cache eviction handled by Spring Cache AOP
    }
}
