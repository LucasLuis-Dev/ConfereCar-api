package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSortOption;
import br.com.conferecar.api.domain.port.in.GetVehicleChecklistUseCase;
import br.com.conferecar.api.domain.port.in.SearchVehiclesUseCase;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.PagedVehicleResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleChecklistResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import java.math.BigDecimal;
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

    private final SearchVehiclesUseCase searchVehiclesUseCase;
    private final GetVehicleChecklistUseCase getVehicleChecklistUseCase;
    private final CatalogCachedQueryFacade cachedQueryFacade;
    private final WebCatalogMapper mapper;

    public VehicleController(
            SearchVehiclesUseCase searchVehiclesUseCase,
            GetVehicleChecklistUseCase getVehicleChecklistUseCase,
            CatalogCachedQueryFacade cachedQueryFacade,
            WebCatalogMapper mapper
    ) {
        this.searchVehiclesUseCase = searchVehiclesUseCase;
        this.getVehicleChecklistUseCase = getVehicleChecklistUseCase;
        this.cachedQueryFacade = cachedQueryFacade;
        this.mapper = mapper;
    }

    @GetMapping
    public PagedVehicleResponse searchVehicles(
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
        return mapper.toResponse(searchVehiclesUseCase.search(criteria));
    }

    @GetMapping("/{brandSlug}/{generationSlug}")
    public VehicleDetailResponse getVehicleDetail(
            @PathVariable String brandSlug,
            @PathVariable String generationSlug
    ) {
        return cachedQueryFacade.getVehicleDetail(brandSlug, generationSlug);
    }

    @GetMapping("/{brandSlug}/{generationSlug}/checklist")
    public VehicleChecklistResponse getVehicleChecklist(
            @PathVariable String brandSlug,
            @PathVariable String generationSlug
    ) {
        return mapper.toResponse(getVehicleChecklistUseCase.getChecklist(brandSlug, generationSlug));
    }
}
