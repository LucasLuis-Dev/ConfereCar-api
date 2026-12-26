package br.com.conferecar.api.infrastructure.config;

import com.fasterxml.jackson.databind.ObjectMapper;
import org.springframework.amqp.support.converter.Jackson2JsonMessageConverter;
import org.springframework.amqp.support.converter.MessageConverter;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
@ConditionalOnProperty(name = "conferecar.messaging.rabbit-enabled", havingValue = "true", matchIfMissing = true)
public class RabbitMqConfig {

    public static final String EVENTS_EXCHANGE = "conferecar.events";
    public static final String KNOWLEDGE_APPROVED_QUEUE = "catalog.knowledge-approved.q";
    public static final String PRICING_UPDATED_QUEUE = "catalog.pricing-updated.q";
    public static final String CATALOG_VEHICLE_UPDATED_ROUTING_KEY = "catalog.vehicle.updated";

    @Bean
    public MessageConverter jackson2JsonMessageConverter(ObjectMapper objectMapper) {
        return new Jackson2JsonMessageConverter(objectMapper);
    }
}
