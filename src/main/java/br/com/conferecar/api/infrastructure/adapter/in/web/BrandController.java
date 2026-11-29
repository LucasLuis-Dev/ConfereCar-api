package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/brands")
public class BrandController {

    private final CatalogCachedQueryFacade cachedQueryFacade;

    public BrandController(CatalogCachedQueryFacade cachedQueryFacade) {
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @GetMapping
    public List<BrandSummaryResponse> listBrands() {
        return cachedQueryFacade.listActiveBrands();
    }
}
