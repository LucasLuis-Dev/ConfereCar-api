package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.port.in.GetSitemapVehiclesUseCase;
import br.com.conferecar.api.domain.port.in.GetVehicleChecklistUseCase;
import br.com.conferecar.api.domain.port.in.GetVehicleDetailUseCase;
import br.com.conferecar.api.domain.port.in.ListBrandsUseCase;
import br.com.conferecar.api.domain.port.in.SearchVehiclesUseCase;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.PagedVehicleResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.SitemapVehicleEntryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleChecklistResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import br.com.conferecar.api.infrastructure.config.CacheConfig;
import java.util.List;
import org.springframework.cache.annotation.CacheEvict;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.cache.annotation.Caching;
import org.springframework.stereotype.Service;

@Service
public class CatalogCachedQueryFacade {

    private final ListBrandsUseCase listBrandsUseCase;
    private final SearchVehiclesUseCase searchVehiclesUseCase;
    private final GetVehicleDetailUseCase getVehicleDetailUseCase;
    private final GetVehicleChecklistUseCase getVehicleChecklistUseCase;
    private final GetSitemapVehiclesUseCase getSitemapVehiclesUseCase;
    private final WebCatalogMapper mapper;

    public CatalogCachedQueryFacade(
            ListBrandsUseCase listBrandsUseCase,
            SearchVehiclesUseCase searchVehiclesUseCase,
            GetVehicleDetailUseCase getVehicleDetailUseCase,
            GetVehicleChecklistUseCase getVehicleChecklistUseCase,
            GetSitemapVehiclesUseCase getSitemapVehiclesUseCase,
            WebCatalogMapper mapper
    ) {
        this.listBrandsUseCase = listBrandsUseCase;
        this.searchVehiclesUseCase = searchVehiclesUseCase;
        this.getVehicleDetailUseCase = getVehicleDetailUseCase;
        this.getVehicleChecklistUseCase = getVehicleChecklistUseCase;
        this.getSitemapVehiclesUseCase = getSitemapVehiclesUseCase;
        this.mapper = mapper;
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_BRANDS, key = "'active'")
    public List<BrandSummaryResponse> listActiveBrands() {
        return listBrandsUseCase.listActiveBrands().stream()
                .map(mapper::toResponse)
                .toList();
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_VEHICLE_SEARCH, key = "#criteria.toString()")
    public PagedVehicleResponse searchVehicles(VehicleSearchCriteria criteria) {
        return mapper.toResponse(searchVehiclesUseCase.search(criteria));
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_VEHICLE_DETAIL, key = "#brandSlug + ':' + #generationSlug")
    public VehicleDetailResponse getVehicleDetail(String brandSlug, String generationSlug) {
        return mapper.toResponse(getVehicleDetailUseCase.getBySlugs(brandSlug, generationSlug));
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_VEHICLE_CHECKLIST, key = "#brandSlug + ':' + #generationSlug")
    public VehicleChecklistResponse getVehicleChecklist(String brandSlug, String generationSlug) {
        return mapper.toResponse(getVehicleChecklistUseCase.getChecklist(brandSlug, generationSlug));
    }

    @Cacheable(cacheNames = CacheConfig.CACHE_SITEMAP, key = "'all'")
    public List<SitemapVehicleEntryResponse> getSitemapVehicles() {
        return getSitemapVehiclesUseCase.listPublishedVehicles().stream()
                .map(mapper::toResponse)
                .toList();
    }

    @Caching(evict = {
            @CacheEvict(cacheNames = CacheConfig.CACHE_VEHICLE_DETAIL, key = "#brandSlug + ':' + #generationSlug"),
            @CacheEvict(cacheNames = CacheConfig.CACHE_VEHICLE_CHECKLIST, key = "#brandSlug + ':' + #generationSlug"),
            @CacheEvict(cacheNames = CacheConfig.CACHE_VEHICLE_SEARCH, allEntries = true)
    })
    public void evictVehicleDetail(String brandSlug, String generationSlug) {
        // Cache eviction handled by Spring Cache AOP
    }
}
