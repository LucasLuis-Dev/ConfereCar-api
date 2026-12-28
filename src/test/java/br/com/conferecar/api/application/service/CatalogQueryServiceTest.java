package br.com.conferecar.api.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.when;

import br.com.conferecar.api.domain.exception.VehicleNotFoundException;
import br.com.conferecar.api.domain.model.Brand;
import br.com.conferecar.api.domain.model.MaintenanceTier;
import br.com.conferecar.api.domain.model.TransmissionType;
import br.com.conferecar.api.domain.model.UsageProfile;
import br.com.conferecar.api.domain.model.VehicleDetail;
import br.com.conferecar.api.domain.model.VehicleSummary;
import br.com.conferecar.api.domain.port.out.BrandRepositoryPort;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import java.math.BigDecimal;
import java.time.OffsetDateTime;
import java.util.List;
import java.util.Optional;
import java.util.UUID;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class CatalogQueryServiceTest {

    private BrandRepositoryPort brandRepository;
    private VehicleCatalogRepositoryPort catalogRepository;
    private CatalogQueryService service;

    @BeforeEach
    void setUp() {
        brandRepository = mock(BrandRepositoryPort.class);
        catalogRepository = mock(VehicleCatalogRepositoryPort.class);
        service = new CatalogQueryService(brandRepository, catalogRepository);
    }

    @Test
    void shouldListActiveBrands() {
        List<Brand> brands = List.of(new Brand(UUID.randomUUID(), "Renault", "renault", null, 3));
        when(brandRepository.findAllActive()).thenReturn(brands);

        assertThat(service.listActiveBrands()).containsExactlyElementsOf(brands);
    }

    @Test
    void shouldReturnVehicleDetailWhenFound() {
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
                List.of(UsageProfile.PRIMEIRO_CARRO, UsageProfile.URBANO),
                null
        );
        VehicleDetail detail = new VehicleDetail(
                summary,
                null,
                null,
                List.of("Espaço interno"),
                List.of("Acabamento simples"),
                List.of(),
                null,
                null,
                List.of(),
                List.of(),
                "Consenso positivo de donos.",
                List.of(),
                List.of(),
                OffsetDateTime.now()
        );
        when(catalogRepository.findDetailBySlugs("renault", "sandero-1-0-16v-2012"))
                .thenReturn(Optional.of(detail));

        assertThat(service.getBySlugs("renault", "sandero-1-0-16v-2012")).isEqualTo(detail);
    }

    @Test
    void shouldThrowVehicleNotFoundWhenMissing() {
        when(catalogRepository.findDetailBySlugs("renault", "missing"))
                .thenReturn(Optional.empty());

        assertThatThrownBy(() -> service.getBySlugs("renault", "missing"))
                .isInstanceOf(VehicleNotFoundException.class)
                .hasMessageContaining("renault/missing");
    }
}
