package com.tivoq.shared.config;

import io.swagger.v3.oas.models.Components;
import io.swagger.v3.oas.models.OpenAPI;
import io.swagger.v3.oas.models.info.Info;
import io.swagger.v3.oas.models.security.SecurityScheme;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

@Configuration
public class OpenApiConfig {

    public static final String BEARER_SCHEME = "bearerAuth";

    @Bean
    OpenAPI tivoqOpenApi(@Value("${tivoq.system.api-version}") String apiVersion) {
        return new OpenAPI()
                .info(new Info()
                        .title("Tivoq API")
                        .version(apiVersion)
                        .description("""
                                PC toplama, donanım uyumluluğu ve fiyat karşılaştırma API'si.

                                Hatalar `application/problem+json` (RFC 9457) olarak döner; `code` alanı makine \
                                tarafından okunur, `requestId` destek için kullanılır."""))
                .components(new Components().addSecuritySchemes(BEARER_SCHEME, new SecurityScheme()
                        .type(SecurityScheme.Type.HTTP)
                        .scheme("bearer")
                        .bearerFormat("JWT")));
    }
}
