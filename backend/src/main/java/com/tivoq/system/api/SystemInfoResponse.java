package com.tivoq.system.api;

import io.swagger.v3.oas.annotations.media.Schema;
import java.time.Instant;

@Schema(description = "Sunucu ve API sürüm bilgisi")
public record SystemInfoResponse(
        @Schema(example = "Tivoq") String name,
        @Schema(example = "v1") String apiVersion,
        @Schema(description = "Desteklenen en düşük mobil uygulama sürümü", example = "0.1.0")
        String minSupportedClientVersion,
        @Schema(description = "Sunucu zamanı (UTC)") Instant serverTime) {
}
