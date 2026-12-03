package com.tivoq.shared.config;

import jakarta.validation.constraints.NotNull;
import java.time.Duration;
import java.util.Map;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/**
 * Cache bazında TTL. Fiyat içeren cache'lerin TTL'i, fiyat tazelik eşiğinden kısa tutulmalıdır;
 * yanıtlar her zaman gözlem zamanını taşıdığı için eski fiyat "güncel" gibi gösterilmez.
 *
 * @param defaultTtl Tanımlanmamış cache'ler için TTL
 * @param ttl        Cache adı → TTL
 */
@Validated
@ConfigurationProperties(prefix = "tivoq.cache")
public record TivoqCacheProperties(@NotNull Duration defaultTtl, Map<String, Duration> ttl) {

    public TivoqCacheProperties {
        ttl = ttl == null ? Map.of() : Map.copyOf(ttl);
    }
}
