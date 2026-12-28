package br.com.conferecar.api.infrastructure.adapter.in.web;

import br.com.conferecar.api.domain.model.MaintenanceBasketItem;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.PricingSyncTarget;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase.UpdateFipeReferenceCommand;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase.UpdateMaintenanceBasketCommand;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.PositiveOrZero;
import java.math.BigDecimal;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.server.ResponseStatusException;

@RestController
@RequestMapping("/api/v1/internal/pricing")
public class InternalPricingSyncController {

    private static final String SECRET_HEADER = "X-Worker-Secret";

    private final String syncSecret;
    private final VehicleCatalogRepositoryPort catalogRepository;
    private final UpdateFipeReferenceUseCase updateFipeUseCase;
    private final UpdateMaintenanceBasketUseCase updateBasketUseCase;
    private final CatalogCachedQueryFacade cachedQueryFacade;

    public InternalPricingSyncController(
            @Value("${conferecar.worker.sync-secret:}") String syncSecret,
            VehicleCatalogRepositoryPort catalogRepository,
            UpdateFipeReferenceUseCase updateFipeUseCase,
            UpdateMaintenanceBasketUseCase updateBasketUseCase,
            CatalogCachedQueryFacade cachedQueryFacade
    ) {
        this.syncSecret = syncSecret;
        this.catalogRepository = catalogRepository;
        this.updateFipeUseCase = updateFipeUseCase;
        this.updateBasketUseCase = updateBasketUseCase;
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @GetMapping("/targets")
    public ResponseEntity<List<PricingSyncTarget>> listTargets(
            @RequestHeader(value = SECRET_HEADER, required = false) String providedSecret
    ) {
        authorize(providedSecret);
        return ResponseEntity.ok(catalogRepository.findAllPublishedPricingTargets());
    }

    @PostMapping("/fipe")
    public ResponseEntity<Map<String, String>> syncFipe(
            @RequestHeader(value = SECRET_HEADER, required = false) String providedSecret,
            @Valid @RequestBody FipeSyncRequest request
    ) {
        authorize(providedSecret);
        updateFipeUseCase.update(new UpdateFipeReferenceCommand(
                request.eventId() != null ? request.eventId() : UUID.randomUUID(),
                request.correlationId() != null ? request.correlationId() : UUID.randomUUID(),
                request.brandSlug(),
                request.generationSlug(),
                request.fipeCode(),
                request.referenceMonth(),
                request.referenceYear(),
                request.fipePriceBrl(),
                request.recommendedCashMinBrl(),
                request.recommendedCashMaxBrl(),
                request.updatedAt() != null ? request.updatedAt() : OffsetDateTime.now()
        ));
        cachedQueryFacade.evictVehicleDetail(request.brandSlug(), request.generationSlug());
        return ResponseEntity.ok(Map.of("status", "updated"));
    }

    @PostMapping("/maintenance-basket")
    public ResponseEntity<Map<String, String>> syncMaintenanceBasket(
            @RequestHeader(value = SECRET_HEADER, required = false) String providedSecret,
            @Valid @RequestBody BasketSyncRequest request
    ) {
        authorize(providedSecret);
        List<MaintenanceBasketItem> items = request.items().stream()
                .map(i -> new MaintenanceBasketItem(
                        i.partCategory(),
                        i.partName(),
                        i.medianPriceBrl(),
                        i.sampleSize(),
                        i.trustedBrands() != null ? List.copyOf(i.trustedBrands()) : List.of()
                ))
                .toList();

        updateBasketUseCase.update(new UpdateMaintenanceBasketCommand(
                request.eventId() != null ? request.eventId() : UUID.randomUUID(),
                request.correlationId() != null ? request.correlationId() : UUID.randomUUID(),
                request.brandSlug(),
                request.generationSlug(),
                request.totalMedianBrl(),
                request.maintenanceTier(),
                request.collectedAt() != null ? request.collectedAt() : OffsetDateTime.now(),
                items
        ));
        cachedQueryFacade.evictVehicleDetail(request.brandSlug(), request.generationSlug());
        return ResponseEntity.ok(Map.of("status", "updated"));
    }

    private void authorize(String providedSecret) {
        if (syncSecret == null || syncSecret.isBlank()) {
            throw new ResponseStatusException(
                    HttpStatus.SERVICE_UNAVAILABLE,
                    "Worker sync secret is not configured"
            );
        }
        if (providedSecret == null || providedSecret.isBlank()) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Missing worker secret");
        }
        byte[] expected = syncSecret.getBytes(StandardCharsets.UTF_8);
        byte[] actual = providedSecret.getBytes(StandardCharsets.UTF_8);
        if (!MessageDigest.isEqual(expected, actual)) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED, "Invalid worker secret");
        }
    }

    public record FipeSyncRequest(
            UUID eventId,
            UUID correlationId,
            @NotBlank String brandSlug,
            @NotBlank String generationSlug,
            @NotBlank String fipeCode,
            @NotBlank String referenceMonth,
            @NotNull Integer referenceYear,
            @NotNull @Positive BigDecimal fipePriceBrl,
            @NotNull @Positive BigDecimal recommendedCashMinBrl,
            @NotNull @Positive BigDecimal recommendedCashMaxBrl,
            OffsetDateTime updatedAt
    ) {
    }

    public record BasketSyncRequest(
            UUID eventId,
            UUID correlationId,
            @NotBlank String brandSlug,
            @NotBlank String generationSlug,
            @NotNull @Positive BigDecimal totalMedianBrl,
            @NotNull MaintenanceTier maintenanceTier,
            OffsetDateTime collectedAt,
            @NotNull List<@Valid BasketSyncItem> items
    ) {
    }

    public record BasketSyncItem(
            @NotBlank String partCategory,
            @NotBlank String partName,
            @NotNull @Positive BigDecimal medianPriceBrl,
            @PositiveOrZero int sampleSize,
            List<String> trustedBrands
    ) {
    }
}
