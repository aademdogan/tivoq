package com.tivoq.catalog.domain;

import com.tivoq.catalog.ProductCategory;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;
import jakarta.persistence.FetchType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.OneToMany;
import jakarta.persistence.OrderBy;
import jakarta.persistence.Table;
import jakarta.persistence.Version;
import java.time.Instant;
import java.util.LinkedHashSet;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;

/**
 * Katalog ürünü. Teknik özellikler kategoriye göre ayrı tablolarda ({@code *_specs}) tutulur ve
 * buradan referans verilmez: Hibernate'te ters 1:1 ilişkiler tembel yüklenemediği için her ürün
 * için 8 ek sorgu üretirdi. Spec'ler kategoriye göre toplu yüklenir.
 */
@Entity
@Table(name = "products")
public class Product {

    @Id
    private UUID id;

    @Enumerated(EnumType.STRING)
    @Column(name = "category_code", nullable = false)
    private ProductCategory category;

    @ManyToOne(fetch = FetchType.LAZY, optional = false)
    @JoinColumn(name = "brand_id", nullable = false)
    private Brand brand;

    @Column(nullable = false)
    private String name;

    @Column(nullable = false)
    private String model;

    private String variant;

    @Column(nullable = false)
    private String slug;

    @Column(name = "image_url")
    private String imageUrl;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private ProductStatus status;

    @JdbcTypeCode(SqlTypes.JSON)
    @Column(name = "extra_specs", nullable = false)
    private Map<String, Object> extraSpecs;

    @Column(name = "data_source", nullable = false)
    private String dataSource;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    @Column(name = "updated_at", nullable = false)
    private Instant updatedAt;

    @Version
    private long version;

    @OneToMany(mappedBy = "product", fetch = FetchType.LAZY)
    @OrderBy("type ASC, value ASC")
    private Set<ProductIdentifier> identifiers = new LinkedHashSet<>();

    protected Product() {
    }

    public UUID getId() {
        return id;
    }

    public ProductCategory getCategory() {
        return category;
    }

    public Brand getBrand() {
        return brand;
    }

    public String getName() {
        return name;
    }

    public String getModel() {
        return model;
    }

    public String getVariant() {
        return variant;
    }

    public String getSlug() {
        return slug;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public ProductStatus getStatus() {
        return status;
    }

    public Map<String, Object> getExtraSpecs() {
        return extraSpecs == null ? Map.of() : Map.copyOf(extraSpecs);
    }

    public String getDataSource() {
        return dataSource;
    }

    public boolean isDemo() {
        return DataSources.isDemo(dataSource);
    }

    public Instant getCreatedAt() {
        return createdAt;
    }

    public Instant getUpdatedAt() {
        return updatedAt;
    }

    public Set<ProductIdentifier> getIdentifiers() {
        return Set.copyOf(identifiers);
    }
}
