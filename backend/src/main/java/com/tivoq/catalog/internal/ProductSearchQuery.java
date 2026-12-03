package com.tivoq.catalog.internal;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.spec.MemoryType;
import com.tivoq.catalog.spec.MotherboardFormFactor;
import org.springframework.lang.Nullable;

/** Ürün arama ölçütleri; tüm alanlar opsiyoneldir ve VE ile birleşir. */
public record ProductSearchQuery(
        @Nullable ProductCategory category,
        @Nullable String brandSlug,
        @Nullable String text,
        @Nullable String socket,
        @Nullable MemoryType memoryType,
        @Nullable MotherboardFormFactor formFactor) {
}
