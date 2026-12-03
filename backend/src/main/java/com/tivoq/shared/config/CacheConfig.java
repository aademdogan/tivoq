package com.tivoq.shared.config;

import org.springframework.boot.autoconfigure.cache.RedisCacheManagerBuilderCustomizer;
import org.springframework.cache.annotation.CachingConfigurer;
import org.springframework.cache.annotation.EnableCaching;
import org.springframework.cache.interceptor.CacheErrorHandler;
import org.springframework.cache.interceptor.LoggingCacheErrorHandler;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.core.Ordered;
import org.springframework.core.annotation.Order;
import org.springframework.data.redis.cache.RedisCacheConfiguration;

/**
 * Redis cache. Cache bir hızlandırıcıdır, doğruluk kaynağı değildir: Redis erişilemezse istek
 * hata vermez, doğrudan veritabanına gider ({@link LoggingCacheErrorHandler}).
 */
@Configuration
@EnableCaching
public class CacheConfig implements CachingConfigurer {

    static final String KEY_PREFIX = "tivoq:";

    @Bean
    // Önce çalışır: TTL ve önek. Modül customizer'ları (serializer) bunun üzerine ekler, ezilmez.
    @Order(Ordered.HIGHEST_PRECEDENCE)
    RedisCacheManagerBuilderCustomizer tivoqCacheCustomizer(TivoqCacheProperties properties) {
        return builder -> {
            builder.cacheDefaults(baseConfig().entryTtl(properties.defaultTtl()));
            properties.ttl().forEach((cacheName, ttl) ->
                    builder.withCacheConfiguration(cacheName, baseConfig().entryTtl(ttl)));
        };
    }

    /** Tüm Tivoq cache'lerinin ortak temeli: önek, null değer saklamama. Modüller TTL ve serializer ekler. */
    public static RedisCacheConfiguration baseConfig() {
        return RedisCacheConfiguration.defaultCacheConfig()
                .disableCachingNullValues()
                .prefixCacheNameWith(KEY_PREFIX);
    }

    @Override
    public CacheErrorHandler errorHandler() {
        return new LoggingCacheErrorHandler(true);
    }
}
