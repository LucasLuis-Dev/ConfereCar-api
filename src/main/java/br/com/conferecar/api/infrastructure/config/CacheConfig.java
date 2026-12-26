package br.com.conferecar.api.infrastructure.config;

import br.com.conferecar.api.infrastructure.adapter.in.web.dto.BrandSummaryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.PagedVehicleResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.SitemapVehicleEntryResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleChecklistResponse;
import br.com.conferecar.api.infrastructure.adapter.in.web.dto.VehicleDetailResponse;
import com.fasterxml.jackson.databind.JavaType;
import com.fasterxml.jackson.databind.ObjectMapper;
import com.fasterxml.jackson.databind.SerializationFeature;
import com.fasterxml.jackson.datatype.jsr310.JavaTimeModule;
import java.time.Duration;
import java.util.List;
import java.util.Map;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.cache.Cache;
import org.springframework.cache.CacheManager;
import org.springframework.cache.annotation.CachingConfigurer;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.cache.concurrent.ConcurrentMapCacheManager;
import org.springframework.cache.interceptor.CacheErrorHandler;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.data.redis.cache.RedisCacheConfiguration;
import org.springframework.data.redis.cache.RedisCacheManager;
import org.springframework.data.redis.connection.RedisConnectionFactory;
import org.springframework.data.redis.serializer.GenericJackson2JsonRedisSerializer;
import org.springframework.data.redis.serializer.Jackson2JsonRedisSerializer;
import org.springframework.data.redis.serializer.RedisSerializationContext;

@Configuration
@EnableCaching
public class CacheConfig implements CachingConfigurer {

    public static final String CACHE_BRANDS = "brands";
    public static final String CACHE_VEHICLE_DETAIL = "vehicle-detail";
    public static final String CACHE_VEHICLE_SEARCH = "vehicle-search";
    public static final String CACHE_VEHICLE_CHECKLIST = "vehicle-checklist";
    public static final String CACHE_SITEMAP = "sitemap";

    private static final Logger log = LoggerFactory.getLogger(CacheConfig.class);

    @Bean
    @ConditionalOnProperty(name = "conferecar.cache.redis-enabled", havingValue = "true", matchIfMissing = true)
    public RedisCacheManager cacheManager(RedisConnectionFactory connectionFactory) {
        ObjectMapper mapper = new ObjectMapper()
                .registerModule(new JavaTimeModule())
                .disable(SerializationFeature.WRITE_DATES_AS_TIMESTAMPS);

        RedisCacheConfiguration defaults = RedisCacheConfiguration.defaultCacheConfig()
                .entryTtl(Duration.ofMinutes(10))
                .disableCachingNullValues()
                .serializeValuesWith(RedisSerializationContext.SerializationPair.fromSerializer(
                        new GenericJackson2JsonRedisSerializer(mapper)
                ));

        JavaType brandsListType = mapper.getTypeFactory().constructCollectionType(List.class, BrandSummaryResponse.class);
        JavaType sitemapListType = mapper.getTypeFactory().constructCollectionType(List.class, SitemapVehicleEntryResponse.class);

        Map<String, RedisCacheConfiguration> perCacheTtl = Map.of(
                CACHE_BRANDS, typedCacheConfig(Duration.ofMinutes(30), new Jackson2JsonRedisSerializer<>(mapper, brandsListType)),
                CACHE_VEHICLE_DETAIL, typedCacheConfig(Duration.ofMinutes(10), new Jackson2JsonRedisSerializer<>(mapper, VehicleDetailResponse.class)),
                CACHE_VEHICLE_SEARCH, typedCacheConfig(Duration.ofMinutes(10), new Jackson2JsonRedisSerializer<>(mapper, PagedVehicleResponse.class)),
                CACHE_VEHICLE_CHECKLIST, typedCacheConfig(Duration.ofMinutes(15), new Jackson2JsonRedisSerializer<>(mapper, VehicleChecklistResponse.class)),
                CACHE_SITEMAP, typedCacheConfig(Duration.ofMinutes(15), new Jackson2JsonRedisSerializer<>(mapper, sitemapListType))
        );

        return RedisCacheManager.builder(connectionFactory)
                .cacheDefaults(defaults)
                .withInitialCacheConfigurations(perCacheTtl)
                .build();
    }

    @Bean
    @ConditionalOnProperty(name = "conferecar.cache.redis-enabled", havingValue = "false")
    public CacheManager inMemoryCacheManager() {
        log.info("Redis cache disabled; using in-memory ConcurrentMapCacheManager");
        return new ConcurrentMapCacheManager(
                CACHE_BRANDS,
                CACHE_VEHICLE_DETAIL,
                CACHE_VEHICLE_SEARCH,
                CACHE_VEHICLE_CHECKLIST,
                CACHE_SITEMAP
        );
    }

    private <T> RedisCacheConfiguration typedCacheConfig(Duration ttl, Jackson2JsonRedisSerializer<T> serializer) {
        return RedisCacheConfiguration.defaultCacheConfig()
                .entryTtl(ttl)
                .disableCachingNullValues()
                .serializeValuesWith(RedisSerializationContext.SerializationPair.fromSerializer(serializer));
    }

    @Override
    public CacheErrorHandler errorHandler() {
        return new CacheErrorHandler() {
            @Override
            public void handleCacheGetError(RuntimeException exception, Cache cache, Object key) {
                log.warn("Redis cache GET fallback to DB for cache={} key={}: {}", cache.getName(), key, exception.getMessage());
            }

            @Override
            public void handleCachePutError(RuntimeException exception, Cache cache, Object key, Object value) {
                log.warn("Redis cache PUT skipped for cache={} key={}: {}", cache.getName(), key, exception.getMessage());
            }

            @Override
            public void handleCacheEvictError(RuntimeException exception, Cache cache, Object key) {
                log.warn("Redis cache EVICT skipped for cache={} key={}: {}", cache.getName(), key, exception.getMessage());
            }

            @Override
            public void handleCacheClearError(RuntimeException exception, Cache cache) {
                log.warn("Redis cache CLEAR skipped for cache={}: {}", cache.getName(), exception.getMessage());
            }
        };
    }
}
