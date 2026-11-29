package br.com.conferecar.api.infrastructure.config;

import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    @Bean
    public OpenAPI confereCarOpenApi() {
        return new OpenAPI()
                .info(new Info()
                        .title("ConfereCar Public & BFF API")
                        .version("1.0.0")
                        .description("API pública e BFF do ConfereCar para catálogo por geração/motorização, cesta de manutenção, FIPE e checklist pré-compra."));
    }
}
