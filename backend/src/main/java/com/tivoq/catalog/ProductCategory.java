package com.tivoq.catalog;

/**
 * Ürün kategorileri. Kod değerleri {@code product_categories} tablosuyla birebir aynıdır
 * (tutarlılık entegrasyon testinde doğrulanır). Görünen ad veritabanından gelir.
 */
public enum ProductCategory {
    CPU(SpecKind.CPU),
    MOTHERBOARD(SpecKind.MOTHERBOARD),
    MEMORY(SpecKind.MEMORY),
    GPU(SpecKind.GPU),
    SSD(SpecKind.STORAGE),
    HDD(SpecKind.STORAGE),
    PSU(SpecKind.PSU),
    CASE(SpecKind.CASE),
    CPU_COOLER(SpecKind.COOLER),
    CASE_FAN(SpecKind.NONE),
    THERMAL_PASTE(SpecKind.NONE),
    MONITOR(SpecKind.NONE),
    KEYBOARD(SpecKind.NONE),
    MOUSE(SpecKind.NONE),
    HEADSET(SpecKind.NONE),
    OTHER(SpecKind.NONE);

    /** Hangi tip güvenli teknik özellik tablosunun kullanıldığı. NONE: yalnızca extra_specs. */
    public enum SpecKind { CPU, MOTHERBOARD, MEMORY, GPU, PSU, CASE, COOLER, STORAGE, NONE }

    private final SpecKind specKind;

    ProductCategory(SpecKind specKind) {
        this.specKind = specKind;
    }

    public SpecKind specKind() {
        return specKind;
    }
}
