package com.tivoq.catalog.domain;

/** Kayıt kaynağı etiketleri. */
public final class DataSources {

    /** Açıkça demo olarak işaretlenmiş, doğrulanmamış tohum verisi. Uygulamada "Demo veri" rozetiyle gösterilir. */
    public static final String DEMO_SEED = "demo-seed";

    private DataSources() {
    }

    public static boolean isDemo(String source) {
        return source != null && source.startsWith(DEMO_SEED);
    }
}
