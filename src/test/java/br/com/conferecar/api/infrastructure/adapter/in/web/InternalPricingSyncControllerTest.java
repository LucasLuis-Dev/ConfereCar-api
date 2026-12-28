package br.com.conferecar.api.infrastructure.adapter.in.web;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import br.com.conferecar.api.domain.model.PricingSyncTarget;
import br.com.conferecar.api.domain.port.in.UpdateFipeReferenceUseCase;
import br.com.conferecar.api.domain.port.in.UpdateMaintenanceBasketUseCase;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import java.math.BigDecimal;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.TestPropertySource;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(controllers = {InternalPricingSyncController.class, GlobalExceptionHandler.class})
@TestPropertySource(properties = "conferecar.worker.sync-secret=test-secret-123")
class InternalPricingSyncControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private VehicleCatalogRepositoryPort catalogRepository;

    @MockitoBean
    private UpdateFipeReferenceUseCase updateFipeUseCase;

    @MockitoBean
    private UpdateMaintenanceBasketUseCase updateBasketUseCase;

    @MockitoBean
    private CatalogCachedQueryFacade cachedQueryFacade;

    @Test
    void shouldRejectRequestsWithoutValidSecret() throws Exception {
        mockMvc.perform(get("/api/v1/internal/pricing/targets"))
                .andExpect(status().isUnauthorized());

        mockMvc.perform(get("/api/v1/internal/pricing/targets")
                        .header("X-Worker-Secret", "wrong-secret"))
                .andExpect(status().isUnauthorized());
    }

    @Test
    void shouldListPricingTargetsWithValidSecret() throws Exception {
        PricingSyncTarget target = new PricingSyncTarget(
                UUID.randomUUID(),
                "renault",
                "Renault",
                "Sandero",
                "sandero-1-0-16v-2012",
                "Sandero 1.0 16V D4D (2011-2014)",
                2011,
                2014,
                "025144-5",
                2012,
                new BigDecimal("28950.00"),
                List.of("FILTROS", "VELAS")
        );
        when(catalogRepository.findAllPublishedPricingTargets()).thenReturn(List.of(target));

        mockMvc.perform(get("/api/v1/internal/pricing/targets")
                        .header("X-Worker-Secret", "test-secret-123"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].fipeCode").value("025144-5"))
                .andExpect(jsonPath("$[0].generationSlug").value("sandero-1-0-16v-2012"));
    }

    @Test
    void shouldSyncFipeAndEvictCache() throws Exception {
        String body = """
                {
                  "brandSlug": "renault",
                  "generationSlug": "sandero-1-0-16v-2012",
                  "fipeCode": "025144-5",
                  "referenceMonth": "janeiro de 2027",
                  "referenceYear": 2012,
                  "fipePriceBrl": 28600.00,
                  "recommendedCashMinBrl": 25200.00,
                  "recommendedCashMaxBrl": 27500.00
                }
                """;

        mockMvc.perform(post("/api/v1/internal/pricing/fipe")
                        .header("X-Worker-Secret", "test-secret-123")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("updated"));

        verify(updateFipeUseCase).update(any());
        verify(cachedQueryFacade).evictVehicleDetail("renault", "sandero-1-0-16v-2012");
    }

    @Test
    void shouldSyncMaintenanceBasketAndEvictCache() throws Exception {
        String body = """
                {
                  "brandSlug": "renault",
                  "generationSlug": "sandero-1-0-16v-2012",
                  "totalMedianBrl": 2490.00,
                  "maintenanceTier": "LOW",
                  "items": [
                    {
                      "partCategory": "FILTROS",
                      "partName": "Kit filtros",
                      "medianPriceBrl": 165.00,
                      "sampleSize": 10,
                      "trustedBrands": ["Tecfil", "Mann"]
                    }
                  ]
                }
                """;

        mockMvc.perform(post("/api/v1/internal/pricing/maintenance-basket")
                        .header("X-Worker-Secret", "test-secret-123")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content(body))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.status").value("updated"));

        verify(updateBasketUseCase).update(any());
        verify(cachedQueryFacade).evictVehicleDetail("renault", "sandero-1-0-16v-2012");
    }
}
