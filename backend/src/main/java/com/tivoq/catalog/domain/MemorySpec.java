package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.MemoryFormFactor;
import com.tivoq.catalog.spec.MemoryType;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "memory_specs")
public class MemorySpec extends AbstractSpec {

    @Column(name = "memory_type")
    private String memoryType;
    @Column(name = "form_factor")
    private String formFactor;
    @Column(name = "module_count")
    private Short moduleCount;
    @Column(name = "module_capacity_gb")
    private Short moduleCapacityGb;
    @Column(name = "speed_mts")
    private Integer speedMts;
    @Column(name = "cas_latency")
    private Short casLatency;
    private Boolean ecc;
    private Boolean registered;

    protected MemorySpec() {
    }

    @Nullable public MemoryType getMemoryType() { return enumOf(memoryType, MemoryType.class); }
    @Nullable public MemoryFormFactor getFormFactor() { return enumOf(formFactor, MemoryFormFactor.class); }
    @Nullable public Short getModuleCount() { return moduleCount; }
    @Nullable public Short getModuleCapacityGb() { return moduleCapacityGb; }
    @Nullable public Integer getSpeedMts() { return speedMts; }
    @Nullable public Short getCasLatency() { return casLatency; }
    @Nullable public Boolean getEcc() { return ecc; }
    @Nullable public Boolean getRegistered() { return registered; }

    /** Toplam kapasite; modül sayısı veya modül kapasitesi bilinmiyorsa {@code null}. */
    @Nullable
    public Integer getTotalCapacityGb() {
        return moduleCount == null || moduleCapacityGb == null ? null : moduleCount * moduleCapacityGb;
    }
}
