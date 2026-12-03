package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.domain.CpuSpec;
import com.tivoq.catalog.domain.MemorySpec;
import com.tivoq.catalog.domain.MotherboardSpec;
import com.tivoq.catalog.domain.Product;
import com.tivoq.catalog.domain.ProductIdentifier;
import com.tivoq.catalog.domain.ProductStatus;
import com.tivoq.catalog.spec.MemoryType;
import com.tivoq.catalog.spec.MotherboardFormFactor;
import jakarta.persistence.criteria.CriteriaBuilder;
import jakarta.persistence.criteria.Predicate;
import jakarta.persistence.criteria.Root;
import jakarta.persistence.criteria.Subquery;
import java.util.Locale;
import java.util.UUID;
import org.springframework.data.jpa.domain.Specification;

/**
 * Ürün filtreleri. Spec filtreleri ilgili spec tablosunda {@code EXISTS} alt sorgusu olarak uygulanır;
 * spec'i bilinmeyen (NULL) ürünler filtreye uymaz — "bilinmiyor" asla "uyuyor" sayılmaz.
 */
public final class ProductSpecifications {

    private ProductSpecifications() {
    }

    public static Specification<Product> hasStatus(ProductStatus status) {
        return (root, query, cb) -> cb.equal(root.get("status"), status);
    }

    public static Specification<Product> inCategory(ProductCategory category) {
        return (root, query, cb) -> cb.equal(root.get("category"), category);
    }

    public static Specification<Product> brandSlug(String slug) {
        return (root, query, cb) -> cb.equal(root.get("brand").get("slug"), slug);
    }

    /**
     * Ad üzerinde büyük/küçük harf duyarsız içerir araması (trigram indeksli) veya tam MPN/GTIN eşleşmesi.
     * Normalizasyon {@link Locale#ROOT} ile yapılır; Türkçe locale'de "I" → "ı" dönüşümü aramayı bozmaz.
     */
    public static Specification<Product> matchesText(String text) {
        String trimmed = text.trim();
        String pattern = "%" + escapeLike(trimmed.toLowerCase(Locale.ROOT)) + "%";
        String identifier = trimmed.toUpperCase(Locale.ROOT).replace(" ", "");
        return (root, query, cb) -> {
            Subquery<UUID> ids = query.subquery(UUID.class);
            Root<ProductIdentifier> pi = ids.from(ProductIdentifier.class);
            ids.select(pi.get("product").get("id"))
                    .where(cb.equal(pi.get("value"), identifier));
            return cb.or(
                    cb.like(cb.lower(root.get("name")), pattern, '\\'),
                    root.get("id").in(ids));
        };
    }

    /** CPU veya anakart soketi. */
    public static Specification<Product> socket(String socket) {
        return (root, query, cb) -> cb.or(
                specExists(root, query, cb, CpuSpec.class, "socket", socket),
                specExists(root, query, cb, MotherboardSpec.class, "socket", socket));
    }

    /** Anakartın desteklediği veya RAM modülünün bellek türü. */
    public static Specification<Product> memoryType(MemoryType type) {
        return (root, query, cb) -> cb.or(
                specExists(root, query, cb, MotherboardSpec.class, "memoryType", type.name()),
                specExists(root, query, cb, MemorySpec.class, "memoryType", type.name()));
    }

    public static Specification<Product> motherboardFormFactor(MotherboardFormFactor formFactor) {
        return (root, query, cb) -> specExists(root, query, cb, MotherboardSpec.class, "formFactor", formFactor.name());
    }

    /** Sayım sorgusu dışında markayı aynı sorguda getirir (sayfadaki her ürün için ek sorgu olmaz). */
    public static Specification<Product> fetchBrand() {
        return (root, query, cb) -> {
            Class<?> resultType = query.getResultType();
            if (resultType != Long.class && resultType != long.class) {
                root.fetch("brand");
            }
            return cb.conjunction();
        };
    }

    private static <S> Predicate specExists(Root<Product> root, jakarta.persistence.criteria.CriteriaQuery<?> query,
                                            CriteriaBuilder cb, Class<S> specType, String field, Object value) {
        Subquery<Integer> sub = query.subquery(Integer.class);
        Root<S> spec = sub.from(specType);
        sub.select(cb.literal(1)).where(
                cb.equal(spec.get("productId"), root.get("id")),
                cb.equal(spec.get(field), value));
        return cb.exists(sub);
    }

    static String escapeLike(String value) {
        return value.replace("\\", "\\\\").replace("%", "\\%").replace("_", "\\_");
    }
}
