package com.tivoq.catalog.api;

import io.swagger.v3.oas.annotations.media.Schema;
import java.time.Instant;
import java.util.List;
import java.util.Map;
import java.util.UUID;

@Schema(description = "Ürün detayı: teknik özellikler, kaynak ve doğrulama bilgisi")
public record ProductDetailResponse(
        UUID id,
        String slug,
        String category,
        String categoryName,
        BrandResponse brand,
        String name,
        String model,
        String variant,
        String imageUrl,
        String status,
        boolean demo,
        List<Identifier> identifiers,
        List<SpecGroup> specGroups,
        @Schema(description = "Uyumluluk için kritik olup bilinmeyen özellikler (etiketleri)") List<String> missingCriticalSpecs,
        Map<String, Object> extraSpecs,
        Provenance provenance,
        Instant updatedAt) {

    public record Identifier(String type, String value) {
    }

    public record SpecGroup(String title, List<SpecItem> items) {
    }

    @Schema(description = "Tek teknik özellik. known=false ise value \"Bilinmiyor\"dur.")
    public record SpecItem(String key, String label, String value, boolean known, boolean critical) {
    }

    @Schema(description = "Verinin kaynağı. verified=false: üretici verisiyle doğrulanmadı.")
    public record Provenance(String dataSource, String specSource, Instant verifiedAt, String verifiedBy, boolean verified) {
    }
}
