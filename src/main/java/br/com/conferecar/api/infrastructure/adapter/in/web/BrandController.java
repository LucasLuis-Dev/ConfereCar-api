package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import java.util.List;
import java.util.concurrent.TimeUnit;
import org.springframework.http.CacheControl;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/brands")
public class BrandController {

    private static final CacheControl PUBLIC_BRAND_CACHE = CacheControl
            .maxAge(10, TimeUnit.MINUTES)
            .cachePublic()
            .sMaxAge(2, TimeUnit.HOURS)
            .staleWhileRevalidate(24, TimeUnit.HOURS);

    private final CatalogCachedQueryFacade cachedQueryFacade;

    public BrandController(CatalogCachedQueryFacade cachedQueryFacade) {
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @GetMapping
    public ResponseEntity<List<BrandSummaryResponse>> listBrands() {
        return ResponseEntity.ok()
                .cacheControl(PUBLIC_BRAND_CACHE)
                .body(cachedQueryFacade.listActiveBrands());
    }
}
