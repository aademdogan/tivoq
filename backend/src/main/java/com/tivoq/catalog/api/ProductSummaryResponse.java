package com.tivoq.catalog.api;

import io.swagger.v3.oas.annotations.media.Schema;
import java.util.List;
import java.util.UUID;

@Schema(description = "Liste görünümü için ürün özeti (fiyat Faz 4'te eklenecek)")
public record ProductSummaryResponse(
        UUID id,
        String slug,
        String category,
        BrandResponse brand,
        String name,
        String model,
        String variant,
        String imageUrl,
        @Schema(description = "Bilinen en önemli 2-4 teknik özellik, biçimlendirilmiş") List<String> keySpecs,
        @Schema(description = "Doğrulanmamış demo verisi mi") boolean demo) {
}
