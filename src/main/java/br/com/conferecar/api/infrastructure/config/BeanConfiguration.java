package br.com.conferecar.api.infrastructure.config;

import br.com.conferecar.api.application.service.CatalogIngestionService;
import br.com.conferecar.api.application.service.CatalogQueryService;
import br.com.conferecar.api.domain.port.out.BrandRepositoryPort;
import br.com.conferecar.api.domain.port.out.CatalogEventPublisherPort;
import br.com.conferecar.api.domain.port.out.ProcessedEventRepositoryPort;
import br.com.conferecar.api.domain.port.out.VehicleCatalogRepositoryPort;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class BeanConfiguration {

    @Bean
    public CatalogQueryService catalogQueryService(
            BrandRepositoryPort brandRepository,
            VehicleCatalogRepositoryPort catalogRepository
    ) {
        return new CatalogQueryService(brandRepository, catalogRepository);
    }

    @Bean
    public CatalogIngestionService catalogIngestionService(
            VehicleCatalogRepositoryPort catalogRepository,
            ProcessedEventRepositoryPort processedEventRepository,
            CatalogEventPublisherPort eventPublisher
    ) {
        return new CatalogIngestionService(catalogRepository, processedEventRepository, eventPublisher);
    }
}
