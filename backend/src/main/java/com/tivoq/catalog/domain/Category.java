package com.tivoq.catalog.domain;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Table;
import org.hibernate.annotations.Immutable;

/** Referans verisi: yalnızca migration ile değişir. */
@Entity
@Immutable
@Table(name = "product_categories")
public class Category {

    @Id
    private String code;

    @Column(nullable = false)
    private String name;

    @Column(name = "sort_order", nullable = false)
    private short sortOrder;

    @Column(name = "build_component", nullable = false)
    private boolean buildComponent;

    protected Category() {
    }

    public String getCode() {
        return code;
    }

    public String getName() {
        return name;
    }

    public short getSortOrder() {
        return sortOrder;
    }

    public boolean isBuildComponent() {
        return buildComponent;
    }
}
