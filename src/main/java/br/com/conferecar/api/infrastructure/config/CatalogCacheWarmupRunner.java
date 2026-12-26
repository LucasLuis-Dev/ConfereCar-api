package br.com.conferecar.api.infrastructure.config;

import br.com.conferecar.api.domain.model.VehicleSearchCriteria;
import br.com.conferecar.api.domain.model.VehicleSortOption;
import br.com.conferecar.api.infrastructure.adapter.in.web.CatalogCachedQueryFacade;
import java.util.List;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.boot.context.event.ApplicationReadyEvent;
import org.springframework.context.ApplicationListener;
import org.springframework.stereotype.Component;

@Component
@ConditionalOnProperty(name = "conferecar.cache.warmup-enabled", havingValue = "true", matchIfMissing = true)
public class CatalogCacheWarmupRunner implements ApplicationListener<ApplicationReadyEvent> {

    private static final Logger log = LoggerFactory.getLogger(CatalogCacheWarmupRunner.class);

    private static final List<String[]> TOP_SHOWCASE_SLUGS = List.of(
            new String[]{"toyota", "corolla-2-0-xei-2013"},
            new String[]{"hyundai", "hb20-1-0-kappa-2015"},
            new String[]{"honda", "civic-2-0-lxr-2015"},
            new String[]{"chevrolet", "onix-1-0-spe4-2017"}
    );

    private final CatalogCachedQueryFacade cachedQueryFacade;

    public CatalogCacheWarmupRunner(CatalogCachedQueryFacade cachedQueryFacade) {
        this.cachedQueryFacade = cachedQueryFacade;
    }

    @Override
    public void onApplicationEvent(ApplicationReadyEvent event) {
        Thread.ofVirtual().name("catalog-cache-warmup").start(this::warmUp);
    }

    private void warmUp() {
        long start = System.currentTimeMillis();
        int warmed = 0;

        warmed += runSafe("brands", cachedQueryFacade::listActiveBrands);
        warmed += runSafe("vehicles-home-p0", () -> cachedQueryFacade.searchVehicles(
                new VehicleSearchCriteria(null, null, null, null, null, null, null, VehicleSortOption.POPULARITY_DESC, 0, 12)
        ));
        warmed += runSafe("vehicles-all-p0", () -> cachedQueryFacade.searchVehicles(
                new VehicleSearchCriteria(null, null, null, null, null, null, null, VehicleSortOption.POPULARITY_DESC, 0, 100)
        ));
        warmed += runSafe("vehicles-all-p1", () -> cachedQueryFacade.searchVehicles(
                new VehicleSearchCriteria(null, null, null, null, null, null, null, VehicleSortOption.POPULARITY_DESC, 1, 100)
        ));

        for (String[] pair : TOP_SHOWCASE_SLUGS) {
            warmed += runSafe("detail-" + pair[0] + "-" + pair[1],
                    () -> cachedQueryFacade.getVehicleDetail(pair[0], pair[1]));
        }

        log.info("Catalog cache warm-up completed: {} entries loaded in {} ms",
                warmed, System.currentTimeMillis() - start);
    }

    private int runSafe(String label, Runnable task) {
        try {
            task.run();
            return 1;
        } catch (Exception ex) {
            log.debug("Cache warm-up skipped for {}: {}", label, ex.getMessage());
            return 0;
        }
    }
}
