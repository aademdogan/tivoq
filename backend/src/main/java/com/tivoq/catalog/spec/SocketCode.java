package com.tivoq.catalog.spec;

import java.util.Locale;
import java.util.regex.Pattern;

/**
 * İşlemci soketi kodu, karşılaştırılabilir normalize biçimde: "LGA 1700", "lga-1700" → "LGA1700".
 * Soketler zamanla çoğaldığı için enum değil, doğrulanmış değer nesnesidir.
 */
public final class SocketCode {

    private static final Pattern VALID = Pattern.compile("^[A-Z0-9]{2,16}$");

    private SocketCode() {
    }

    public static String normalize(String raw) {
        if (raw == null) {
            throw new IllegalArgumentException("Soket boş olamaz");
        }
        String normalized = raw.toUpperCase(Locale.ROOT).replaceAll("[\s_-]", "");
        if (!VALID.matcher(normalized).matches()) {
            throw new IllegalArgumentException("Geçersiz soket kodu: " + raw);
        }
        return normalized;
    }
}
