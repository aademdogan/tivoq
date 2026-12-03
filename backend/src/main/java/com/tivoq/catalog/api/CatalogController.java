package com.tivoq.catalog.api;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.internal.CatalogQueryService;
import com.tivoq.catalog.internal.ProductSearchQuery;
import com.tivoq.catalog.internal.ProductSort;
import com.tivoq.catalog.spec.MemoryType;
import com.tivoq.catalog.spec.MotherboardFormFactor;
import com.tivoq.catalog.spec.SocketCode;
import com.tivoq.shared.error.InvalidRequestException;
import com.tivoq.shared.web.PageResponse;
import io.swagger.v3.oas.annotations.Operation;
import io.swagger.v3.oas.annotations.Parameter;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import java.util.List;
import java.util.UUID;
import org.springframework.lang.Nullable;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

@Tag(name = "Catalog", description = "Donanım kataloğu: kategoriler, markalar, ürünler ve teknik özellikler")
@Validated
@RestController
@RequestMapping("/api/v1")
class CatalogController {

    private final CatalogQueryService catalog;

    CatalogController(CatalogQueryService catalog) {
        this.catalog = catalog;
    }

    @Operation(summary = "Kategoriler")
    @GetMapping("/categories")
    List<CategoryResponse> categories() {
        return catalog.listCategories();
    }

    @Operation(summary = "Markalar", description = "Yalnızca yayında ürünü olan markalar; kategoriye göre daraltılabilir.")
    @GetMapping("/brands")
    List<BrandResponse> brands(@RequestParam(required = false) @Nullable ProductCategory category) {
        return catalog.listBrands(category);
    }

    @Operation(summary = "Ürün listeleme ve arama",
            description = "Spec filtreleri (socket, memoryType, formFactor) yalnızca bu bilgisi bilinen ürünleri döndürür.")
    @GetMapping("/products")
    PageResponse<ProductSummaryResponse> products(
            @RequestParam(required = false) @Nullable ProductCategory category,
            @Parameter(description = "Marka slug'ı, ör. 'amd'")
            @RequestParam(required = false) @Nullable @Pattern(regexp = "^[a-z0-9-]{1,60}$") String brand,
            @Parameter(description = "Ad içinde arama veya tam MPN/GTIN")
            @RequestParam(required = false) @Nullable @Size(max = 100) String q,
            @Parameter(description = "İşlemci/anakart soketi, ör. AM5, LGA1700")
            @RequestParam(required = false) @Nullable @Size(max = 20) String socket,
            @RequestParam(required = false) @Nullable MemoryType memoryType,
            @RequestParam(required = false) @Nullable MotherboardFormFactor formFactor,
            @RequestParam(defaultValue = "0") @Min(0) @Max(10_000) int page,
            @RequestParam(defaultValue = "" + PageResponse.DEFAULT_SIZE) @Min(1) @Max(PageResponse.MAX_SIZE) int size,
            @Parameter(description = "name | -name | newest")
            @RequestParam(defaultValue = "name") String sort) {
        var query = new ProductSearchQuery(category, brand, q, normalizeSocket(socket), memoryType, formFactor);
        return catalog.search(query, page, size, ProductSort.fromParam(sort));
    }

    @Operation(summary = "Ürün detayı", description = "Teknik özellikler, bilinmeyen kritik alanlar ve veri kaynağı.")
    @GetMapping("/products/{id}")
    ProductDetailResponse product(@PathVariable UUID id) {
        return catalog.getProduct(id);
    }

    @Nullable
    private static String normalizeSocket(@Nullable String socket) {
        if (socket == null || socket.isBlank()) {
            return null;
        }
        try {
            return SocketCode.normalize(socket);
        } catch (IllegalArgumentException e) {
            throw new InvalidRequestException("Geçersiz soket: " + socket);
        }
    }
}
