package com.tivoq.system;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Pattern;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.validation.annotation.Validated;

/**
 * @param apiVersion               Yayındaki API sürümü (ör. {@code v1})
 * @param minSupportedClientVersion Bu sürümün altındaki mobil istemciler güncellemeye zorlanır (semver)
 */
@Validated
@ConfigurationProperties(prefix = "tivoq.system")
public record SystemProperties(
        @NotBlank String apiVersion,
        @NotBlank @Pattern(regexp = "^\\d+\\.\\d+\\.\\d+$") String minSupportedClientVersion) {
}
