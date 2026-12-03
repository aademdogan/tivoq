package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.MotherboardFormFactor;
import com.tivoq.catalog.spec.PsuFormFactor;
import jakarta.persistence.CollectionTable;
import jakarta.persistence.Column;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Table;
import java.util.LinkedHashSet;
import java.util.Set;
import org.hibernate.annotations.JdbcTypeCode;
import org.hibernate.type.SqlTypes;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "case_specs")
public class CaseSpec extends AbstractSpec {

    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(name = "motherboard_form_factors", columnDefinition = "text[]")
    private String[] motherboardFormFactors;
    @JdbcTypeCode(SqlTypes.ARRAY)
    @Column(name = "psu_form_factors", columnDefinition = "text[]")
    private String[] psuFormFactors;
    @Column(name = "max_gpu_length_mm")
    private Short maxGpuLengthMm;
    @Column(name = "max_cooler_height_mm")
    private Short maxCoolerHeightMm;
    @Column(name = "max_psu_length_mm")
    private Short maxPsuLengthMm;
    @Column(name = "expansion_slots")
    private Short expansionSlots;

    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "case_radiator_mounts", joinColumns = @JoinColumn(name = "case_id"))
    private Set<RadiatorMount> radiatorMounts = new LinkedHashSet<>();

    protected CaseSpec() {
    }

    @Nullable public Set<MotherboardFormFactor> getMotherboardFormFactors() { return enumSet(motherboardFormFactors, MotherboardFormFactor.class); }
    @Nullable public Set<PsuFormFactor> getPsuFormFactors() { return enumSet(psuFormFactors, PsuFormFactor.class); }
    @Nullable public Short getMaxGpuLengthMm() { return maxGpuLengthMm; }
    @Nullable public Short getMaxCoolerHeightMm() { return maxCoolerHeightMm; }
    @Nullable public Short getMaxPsuLengthMm() { return maxPsuLengthMm; }
    @Nullable public Short getExpansionSlots() { return expansionSlots; }
    public Set<RadiatorMount> getRadiatorMounts() { return Set.copyOf(radiatorMounts); }
}
