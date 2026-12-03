package com.tivoq.catalog.internal;

import java.math.BigDecimal;
import java.util.Collection;
import java.util.Locale;
import java.util.function.Function;
import java.util.stream.Collectors;
import org.springframework.lang.Nullable;

/** Teknik değerlerin Türkçe biçimlendirmesi. Girdi {@code null} ise sonuç {@code null} (bilinmiyor). */
final class Fmt {

    private static final Locale TR = Locale.forLanguageTag("tr-TR");

    private Fmt() {
    }

    @Nullable
    static String unit(@Nullable Number value, String unit) {
        return value == null ? null : value + " " + unit;
    }

    @Nullable
    static String ghz(@Nullable Integer mhz) {
        return mhz == null ? null : String.format(TR, "%.1f GHz", mhz / 1000.0);
    }

    @Nullable
    static String capacity(@Nullable Integer gb) {
        if (gb == null) {
            return null;
        }
        return gb >= 1000 && gb % 1000 == 0 ? gb / 1000 + " TB" : gb + " GB";
    }

    @Nullable
    static String yesNo(@Nullable Boolean value) {
        return value == null ? null : (value ? "Var" : "Yok");
    }

    @Nullable
    static String pcie(@Nullable Short generation) {
        return generation == null ? null : "PCIe " + generation + ".0";
    }

    @Nullable
    static String slots(@Nullable BigDecimal width) {
        return width == null ? null : width.stripTrailingZeros().toPlainString().replace('.', ',') + " slot";
    }

    @Nullable
    static String pair(@Nullable Object a, @Nullable Object b, String separator) {
        return a == null || b == null ? null : a + separator + b;
    }

    /** Boş koleksiyon da bilinmiyor sayılır: "hiç yok" bilgisi ayrıca kaydedilmedikçe varsayılamaz. */
    @Nullable
    static <T> String list(@Nullable Collection<T> values, Function<T, String> label) {
        if (values == null || values.isEmpty()) {
            return null;
        }
        return values.stream().map(label).collect(Collectors.joining(", "));
    }

    @Nullable
    static <T, R> R map(@Nullable T value, Function<T, R> mapper) {
        return value == null ? null : mapper.apply(value);
    }
}
