package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.MemoryType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import java.util.Set;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "cpu_specs")
public class CpuSpec extends AbstractSpec {

    private String socket;
    private String generation;
    private Short cores;
    private Short threads;
    @Column(name = "base_clock_mhz")
    private Integer baseClockMhz;
    @Column(name = "boost_clock_mhz")
    private Integer boostClockMhz;
    @Column(name = "tdp_w")
    private Short tdpW;
    @Column(name = "max_power_w")
    private Short maxPowerW;
    @Column(name = "integrated_graphics")
    private Boolean integratedGraphics;
    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(name = "memory_types", columnDefinition = "text[]")
    private String[] memoryTypes;
    @Column(name = "max_memory_gb")
    private Integer maxMemoryGb;
    @Column(name = "pcie_generation")
    private Short pcieGeneration;

    protected CpuSpec() {
    }

    @Nullable public String getSocket() { return socket; }
    @Nullable public String getGeneration() { return generation; }
    @Nullable public Short getCores() { return cores; }
    @Nullable public Short getThreads() { return threads; }
    @Nullable public Integer getBaseClockMhz() { return baseClockMhz; }
    @Nullable public Integer getBoostClockMhz() { return boostClockMhz; }
    @Nullable public Short getTdpW() { return tdpW; }
    @Nullable public Short getMaxPowerW() { return maxPowerW; }
    @Nullable public Boolean getIntegratedGraphics() { return integratedGraphics; }
    @Nullable public Set<MemoryType> getMemoryTypes() { return enumSet(memoryTypes, MemoryType.class); }
    @Nullable public Integer getMaxMemoryGb() { return maxMemoryGb; }
    @Nullable public Short getPcieGeneration() { return pcieGeneration; }
}
