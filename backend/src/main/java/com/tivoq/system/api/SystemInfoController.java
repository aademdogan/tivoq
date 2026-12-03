package com.tivoq.system.api;

import com.tivoq.system.SystemProperties;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.tags.Tag;
import java.time.Clock;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "System", description = "Sistem ve sürüm bilgisi")
@RestController
@RequestMapping("/api/v1/system")
class SystemInfoController {

    static final String PRODUCT_NAME = "Tivoq";

    private final SystemProperties properties;
    private final Clock clock;

    SystemInfoController(SystemProperties properties, Clock clock) {
        this.properties = properties;
        this.clock = clock;
    }

    @Operation(summary = "Sistem bilgisi",
            description = "Mobil istemci açılışta bağlantıyı ve minimum sürüm gereksinimini kontrol eder.")
    @GetMapping("/info")
    SystemInfoResponse info() {
        return new SystemInfoResponse(
                PRODUCT_NAME,
                properties.apiVersion(),
                properties.minSupportedClientVersion(),
                clock.instant());
    }
}
