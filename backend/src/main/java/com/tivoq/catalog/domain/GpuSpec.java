package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.GpuVendor;
import jakarta.persistence.CollectionTable;
import jakarta.persistence.Column;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Table;
import java.math.BigDecimal;
import java.util.LinkedHashSet;
import java.util.Set;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "gpu_specs")
public class GpuSpec extends AbstractSpec {

    @Column(name = "chip_vendor")
    private String chipVendor;
    @Column(name = "gpu_chip")
    private String gpuChip;
    @Column(name = "vram_gb")
    private Short vramGb;
    @Column(name = "vram_type")
    private String vramType;
    @Column(name = "length_mm")
    private Short lengthMm;
    @Column(name = "slot_width", precision = 3, scale = 1)
    private BigDecimal slotWidth;
    @Column(name = "board_power_w")
    private Short boardPowerW;
    @Column(name = "recommended_psu_w")
    private Short recommendedPsuW;
    @Column(name = "pcie_generation")
    private Short pcieGeneration;

    /**
     * Gerekli güç konektörleri. Boş küme iki anlama gelebileceği için (konektör gerektirmiyor / bilinmiyor)
     * Faz 3'te ayrı bir "konektör verisi doğrulandı" bayrağı eklenecek; o zamana kadar boş = bilinmiyor.
     */
    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "gpu_power_connectors", joinColumns = @JoinColumn(name = "gpu_id"))
    private Set<PowerConnector> powerConnectors = new LinkedHashSet<>();

    protected GpuSpec() {
    }

    @Nullable public GpuVendor getChipVendor() { return enumOf(chipVendor, GpuVendor.class); }
    @Nullable public String getGpuChip() { return gpuChip; }
    @Nullable public Short getVramGb() { return vramGb; }
    @Nullable public String getVramType() { return vramType; }
    @Nullable public Short getLengthMm() { return lengthMm; }
    @Nullable public BigDecimal getSlotWidth() { return slotWidth; }
    @Nullable public Short getBoardPowerW() { return boardPowerW; }
    @Nullable public Short getRecommendedPsuW() { return recommendedPsuW; }
    @Nullable public Short getPcieGeneration() { return pcieGeneration; }
    public Set<PowerConnector> getPowerConnectors() { return Set.copyOf(powerConnectors); }
}
