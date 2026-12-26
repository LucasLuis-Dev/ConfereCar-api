package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSortOption;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.PagedVehicleResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleChecklistResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import java.math.BigDecimal;
import java.util.concurrent.TimeUnit;
import org.springframework.http.CacheControl;
import org.springframework.http.ResponseEntity;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Validated
@RestController
@RequestMapping("/api/v1/vehicles")
public class VehicleController {

    private static final CacheControl PUBLIC_VEHICLE_CACHE = CacheControl
            .maxAge(5, TimeUnit.MINUTES)
            .cachePublic()
            .sMaxAge(1, TimeUnit.HOURS)
            .staleWhileRevalidate(24, TimeUnit.HOURS);

    private final CatalogCachedQueryFacade cachedQueryFacade;

    public VehicleController(CatalogCachedQueryFacade cachedQueryFacade) {
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @GetMapping
    public ResponseEntity<PagedVehicleResponse> searchVehicles(
            @RequestParam(required = false) String q,
            @RequestParam(required = false) String brandSlug,
            @RequestParam(required = false) BigDecimal minPrice,
            @RequestParam(required = false) BigDecimal maxPrice,
            @RequestParam(required = false) TransmissionType transmission,
            @RequestParam(required = false) MaintenanceTier maintenanceTier,
            @RequestParam(required = false) UsageProfile usageProfile,
            @RequestParam(defaultValue = "POPULARITY_DESC") VehicleSortOption sort,
            @RequestParam(defaultValue = "0") @Min(0) int page,
            @RequestParam(defaultValue = "12") @Min(1) @Max(100) int size
    ) {
        VehicleSearchCriteria criteria = new VehicleSearchCriteria(
                q,
                brandSlug,
                minPrice,
                maxPrice,
                transmission,
                maintenanceTier,
                usageProfile,
                sort,
                page,
                size
        );
        return ResponseEntity.ok()
                .cacheControl(PUBLIC_VEHICLE_CACHE)
                .body(cachedQueryFacade.searchVehicles(criteria));
    }

    @GetMapping("/{brandSlug}/{generationSlug}")
    public ResponseEntity<VehicleDetailResponse> getVehicleDetail(
            @PathVariable String brandSlug,
            @PathVariable String generationSlug
    ) {
        return ResponseEntity.ok()
                .cacheControl(PUBLIC_VEHICLE_CACHE)
                .body(cachedQueryFacade.getVehicleDetail(brandSlug, generationSlug));
    }

    @GetMapping("/{brandSlug}/{generationSlug}/checklist")
    public ResponseEntity<VehicleChecklistResponse> getVehicleChecklist(
            @PathVariable String brandSlug,
            @PathVariable String generationSlug
    ) {
        return ResponseEntity.ok()
                .cacheControl(PUBLIC_VEHICLE_CACHE)
                .body(cachedQueryFacade.getVehicleChecklist(brandSlug, generationSlug));
    }
}
