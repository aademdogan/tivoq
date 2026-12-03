package com.tivoq.catalog.internal;

import com.fasterxml.jackson.databind.ObjectMapper;
import com.tivoq.catalog.api.ProductDetailResponse;
import com.tivoq.shared.config.CacheConfig;
import org.springframework.boot.autoconfigure.cache.RedisCacheManagerBuilderCustomizer;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.serializer.Jackson2JsonRedisSerializer;
import org.springframework.data.redis.serializer.RedisSerializationContext.SerializationPair;

/**
 * Katalog cache'leri. Değerler tip bilgisi gömülmeden, hedef tipe özel JSON serializer ile saklanır
 * (polimorfik "default typing" güvenlik açığı yok, Java serileştirme yok).
 *
 * <p>Paylaşılan {@code tivoqCacheCustomizer} önce çalışıp TTL'i kurar; burada yalnızca serializer eklenir.
 */
@Configuration
class CatalogCaches {

    static final String PRODUCT_DETAIL = "catalog-product-detail";

    @Bean
    @Order(Ordered.LOWEST_PRECEDENCE)
    RedisCacheManagerBuilderCustomizer catalogCacheCustomizer(ObjectMapper objectMapper) {
        var serializer = new Jackson2JsonRedisSerializer<>(objectMapper, ProductDetailResponse.class);
        return builder -> builder.withCacheConfiguration(PRODUCT_DETAIL,
                builder.getCacheConfigurationFor(PRODUCT_DETAIL).orElseGet(CacheConfig::baseConfig)
                        .serializeValuesWith(SerializationPair.fromSerializer(serializer)));
    }
}
