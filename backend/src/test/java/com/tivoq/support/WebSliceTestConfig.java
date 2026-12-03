package com.tivoq.support;

import com.tivoq.shared.config.SecurityConfig;
import com.tivoq.shared.config.SecurityProperties;
import java.time.Clock;
import java.time.Instant;
import java.time.ZoneOffset;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.test.context.TestConfiguration;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Import;

/** {@code @WebMvcTest} dilimlerine gerçek güvenlik yapılandırmasını ve sabit bir saat ekler. */
@TestConfiguration
@Import(SecurityConfig.class)
@EnableConfigurationProperties(SecurityProperties.class)
public class WebSliceTestConfig {

    public static final Instant FIXED_NOW = Instant.parse("2026-12-03T10:15:30Z");

    @Bean
    Clock clock() {
        return Clock.fixed(FIXED_NOW, ZoneOffset.UTC);
    }
}
