package com.tivoq.shared.config;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.nio.charset.StandardCharsets;
import java.util.Base64;
import org.junit.jupiter.api.Test;

class JwtSecretValidationTest {

    @Test
    void acceptsSecretsOfAtLeast256Bits() {
        String secret = Base64.getEncoder().encodeToString(new byte[32]);
        assertThat(SecurityConfig.hmacKey(secret).getAlgorithm()).isEqualTo("HmacSHA256");
    }

    @Test
    void rejectsShortSecrets() {
        String secret = Base64.getEncoder().encodeToString("too-short".getBytes(StandardCharsets.UTF_8));
        assertThatThrownBy(() -> SecurityConfig.hmacKey(secret))
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("256 bit");
    }

    @Test
    void rejectsNonBase64Secrets() {
        assertThatThrownBy(() -> SecurityConfig.hmacKey("not base64 !!!"))
                .isInstanceOf(IllegalStateException.class)
                .hasMessageContaining("Base64");
    }

    @Test
    void bundledDevelopmentSecretIsValid() {
        // application-dev.yml içindeki değer; uygulamanın yerelde açılabildiğini garanti eder.
        String devSecret = "ZGV2LW9ubHktdGl2b3Etand0LXNlY3JldC1kby1ub3QtdXNlLWluLXByb2Q=";
        assertThat(SecurityConfig.hmacKey(devSecret)).isNotNull();
    }
}
