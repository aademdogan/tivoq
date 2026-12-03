package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.MemoryType;
import com.tivoq.catalog.spec.MotherboardFormFactor;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "motherboard_specs")
public class MotherboardSpec extends AbstractSpec {

    private String socket;
    private String chipset;
    @Column(name = "form_factor")
    private String formFactor;
    @Column(name = "memory_type")
    private String memoryType;
    @Column(name = "memory_slots")
    private Short memorySlots;
    @Column(name = "max_memory_gb")
    private Integer maxMemoryGb;
    @Column(name = "max_memory_speed_mts")
    private Integer maxMemorySpeedMts;
    @Column(name = "ecc_support")
    private Boolean eccSupport;
    @Column(name = "sata_ports")
    private Short sataPorts;
    @Column(name = "m2_slots")
    private Short m2Slots;
    @Column(name = "pcie_x16_slots")
    private Short pcieX16Slots;

    protected MotherboardSpec() {
    }

    @Nullable public String getSocket() { return socket; }
    @Nullable public String getChipset() { return chipset; }
    @Nullable public MotherboardFormFactor getFormFactor() { return enumOf(formFactor, MotherboardFormFactor.class); }
    @Nullable public MemoryType getMemoryType() { return enumOf(memoryType, MemoryType.class); }
    @Nullable public Short getMemorySlots() { return memorySlots; }
    @Nullable public Integer getMaxMemoryGb() { return maxMemoryGb; }
    @Nullable public Integer getMaxMemorySpeedMts() { return maxMemorySpeedMts; }
    @Nullable public Boolean getEccSupport() { return eccSupport; }
    @Nullable public Short getSataPorts() { return sataPorts; }
    @Nullable public Short getM2Slots() { return m2Slots; }
    @Nullable public Short getPcieX16Slots() { return pcieX16Slots; }
}
