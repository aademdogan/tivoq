package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.CoolerType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.Arrays;
import java.util.LinkedHashSet;
import java.util.Set;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "cooler_specs")
public class CoolerSpec extends AbstractSpec {

    @Column(name = "cooler_type")
    private String coolerType;
    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(columnDefinition = "text[]")
    private String[] sockets;
    @Column(name = "height_mm")
    private Short heightMm;
    @Column(name = "radiator_size_mm")
    private Short radiatorSizeMm;
    @Column(name = "rated_tdp_w")
    private Short ratedTdpW;

    protected CoolerSpec() {
    }

    @Nullable public CoolerType getCoolerType() { return enumOf(coolerType, CoolerType.class); }

    /** Desteklenen soketler; kolon NULL ise {@code null} (bilinmiyor). */
    @Nullable
    public Set<String> getSockets() {
        return sockets == null ? null : new LinkedHashSet<>(Arrays.asList(sockets));
    }

    @Nullable public Short getHeightMm() { return heightMm; }
    @Nullable public Short getRadiatorSizeMm() { return radiatorSizeMm; }
    @Nullable public Short getRatedTdpW() { return ratedTdpW; }
}
