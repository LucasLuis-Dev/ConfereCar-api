package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.SitemapVehicleEntryResponse;
import java.util.List;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@RestController
@RequestMapping("/api/v1/sitemap/vehicles")
public class SitemapController {

    private final CatalogCachedQueryFacade cachedQueryFacade;

    public SitemapController(CatalogCachedQueryFacade cachedQueryFacade) {
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @GetMapping
    public List<SitemapVehicleEntryResponse> listSitemapVehicles() {
        return cachedQueryFacade.getSitemapVehicles();
    }
}
