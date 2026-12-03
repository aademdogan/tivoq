package com.tivoq.shared.config;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import java.util.List;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/**
 * Güvenlik ayarları. JWT gizli anahtarı yalnızca ortam değişkeninden gelir; varsayılan değer yoktur
 * (prod'da unutulursa uygulama açılmaz).
 */
@Validated
@ConfigurationProperties(prefix = "tivoq.security")
public record SecurityProperties(@Valid @NotNull Jwt jwt, @Valid @NotNull Cors cors) {

    /**
     * @param secret Base64 kodlu HMAC anahtarı, en az 256 bit
     * @param issuer Beklenen {@code iss} claim'i
     */
    public record Jwt(@NotBlank String secret, @NotBlank String issuer) {
    }

    /** @param allowedOrigins Tam origin listesi; joker karakter kullanılmaz. */
    public record Cors(@NotNull List<String> allowedOrigins) {
    }
}
