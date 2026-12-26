package br.com.conferecar.api.infrastructure.adapter.in.web;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import br.com.conferecar.api.domain.exception.VehicleNotFoundException;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.PageResult;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.domain.port.in.GetVehicleChecklistUseCase;
import br.com.conferecar.api.domain.port.in.SearchVehiclesUseCase;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleCardSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(controllers = {VehicleController.class, GlobalExceptionHandler.class})
@Import(WebCatalogMapper.class)
class VehicleControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private SearchVehiclesUseCase searchVehiclesUseCase;

    @MockitoBean
    private GetVehicleChecklistUseCase getVehicleChecklistUseCase;

    @MockitoBean
    private CatalogCachedQueryFacade cachedQueryFacade;

    @Test
    void shouldReturnPagedVehicles() throws Exception {
        VehicleSummary summary = new VehicleSummary(
                UUID.randomUUID(),
                "Renault",
                "renault",
                "Sandero",
                "sandero-1-0-16v-2012",
                "Sandero 1.0 16V D4D (2011–2014)",
                "D4D",
                2011,
                2014,
                TransmissionType.MANUAL,
                new BigDecimal("28950.00"),
                "dezembro de 2026",
                2012,
                new BigDecimal("2480.50"),
                MaintenanceTier.LOW,
                new BigDecimal("8.1"),
                List.of(UsageProfile.PRIMEIRO_CARRO),
                null
        );
        when(searchVehiclesUseCase.search(any()))
                .thenReturn(new PageResult<>(List.of(summary), 0, 12, 1, 1));

        mockMvc.perform(get("/api/v1/vehicles").param("brandSlug", "renault"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.content[0].generationSlug").value("sandero-1-0-16v-2012"))
                .andExpect(jsonPath("$.totalElements").value(1));
    }

    @Test
    void shouldReturnVehicleDetail() throws Exception {
        VehicleDetailResponse detail = new VehicleDetailResponse(
                new VehicleCardSummaryResponse(
                        UUID.randomUUID(),
                        "Renault",
                        "renault",
                        "Sandero",
                        "sandero-1-0-16v-2012",
                        "Sandero 1.0 16V D4D (2011–2014)",
                        "D4D",
                        2011,
                        2014,
                        TransmissionType.MANUAL,
                        new BigDecimal("28950.00"),
                        "dezembro de 2026",
                        2012,
                        new BigDecimal("2480.50"),
                        MaintenanceTier.LOW,
                        new BigDecimal("8.1"),
                        List.of(UsageProfile.PRIMEIRO_CARRO),
                        null
                ),
                null,
                null,
                List.of("Espaço interno"),
                List.of(),
                List.of(),
                null,
                null,
                List.of(),
                "Consenso positivo.",
                List.of(),
                List.of(),
                OffsetDateTime.now()
        );
        when(cachedQueryFacade.getVehicleDetail("renault", "sandero-1-0-16v-2012")).thenReturn(detail);

        mockMvc.perform(get("/api/v1/vehicles/renault/sandero-1-0-16v-2012"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.summary.brandSlug").value("renault"))
                .andExpect(jsonPath("$.pros[0]").value("Espaço interno"));
    }

    @Test
    void shouldReturnProblemDetailWhenVehicleNotFound() throws Exception {
        when(cachedQueryFacade.getVehicleDetail("renault", "inexistente"))
                .thenThrow(new VehicleNotFoundException("renault", "inexistente"));

        mockMvc.perform(get("/api/v1/vehicles/renault/inexistente"))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.title").value("Vehicle generation not found"))
                .andExpect(jsonPath("$.status").value(404));
    }
}
