package com.tivoq.catalog.domain;

import jakarta.persistence.Column;
import jakarta.persistence.Id;
import jakarta.persistence.MappedSuperclass;
import java.time.Instant;
import java.util.Arrays;
import java.util.EnumSet;
import java.util.Set;
import java.util.UUID;
import org.springframework.lang.Nullable;

/**
 * Kategoriye özel teknik özelliklerin ortak alanları. Tüm özellik alanları nullable'dır:
 * {@code null} = bilinmiyor. Getter'lar boş/varsayılan değer uydurmaz.
 */
@MappedSuperclass
public abstract class AbstractSpec {

    @Id
    @Column(name = "product_id")
    private UUID productId;

    @Column(name = "spec_source", nullable = false)
    private String specSource;

    @Column(name = "verified_at")
    private Instant verifiedAt;

    @Column(name = "verified_by")
    private String verifiedBy;

    public UUID getProductId() {
        return productId;
    }

    public String getSpecSource() {
        return specSource;
    }

    @Nullable
    public Instant getVerifiedAt() {
        return verifiedAt;
    }

    @Nullable
    public String getVerifiedBy() {
        return verifiedBy;
    }

    /** Metin dizisi kolonunu enum kümesine çevirir; kolon NULL ise {@code null} (bilinmiyor) döner. */
    @Nullable
    protected static <E extends Enum<E>> Set<E> enumSet(@Nullable String[] values, Class<E> type) {
        if (values == null) {
            return null;
        }
        EnumSet<E> set = EnumSet.noneOf(type);
        Arrays.stream(values).map(v -> Enum.valueOf(type, v)).forEach(set::add);
        return set;
    }

    @Nullable
    protected static <E extends Enum<E>> E enumOf(@Nullable String value, Class<E> type) {
        return value == null ? null : Enum.valueOf(type, value);
    }
}
