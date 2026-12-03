package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.EfficiencyRating;
import com.tivoq.catalog.spec.PsuFormFactor;
import com.tivoq.catalog.spec.PsuModularity;
import jakarta.persistence.CollectionTable;
import jakarta.persistence.Column;
import jakarta.persistence.ElementCollection;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.Table;
import java.util.LinkedHashSet;
import java.util.Set;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "psu_specs")
public class PsuSpec extends AbstractSpec {

    private Short wattage;
    @Column(name = "efficiency_rating")
    private String efficiencyRating;
    @Column(name = "form_factor")
    private String formFactor;
    @Column(name = "atx_version")
    private String atxVersion;
    private String modularity;
    @Column(name = "length_mm")
    private Short lengthMm;

    @ElementCollection(fetch = FetchType.LAZY)
    @CollectionTable(name = "psu_connectors", joinColumns = @JoinColumn(name = "psu_id"))
    private Set<PowerConnector> connectors = new LinkedHashSet<>();

    protected PsuSpec() {
    }

    @Nullable public Short getWattage() { return wattage; }
    @Nullable public EfficiencyRating getEfficiencyRating() { return enumOf(efficiencyRating, EfficiencyRating.class); }
    @Nullable public PsuFormFactor getFormFactor() { return enumOf(formFactor, PsuFormFactor.class); }
    @Nullable public String getAtxVersion() { return atxVersion; }
    @Nullable public PsuModularity getModularity() { return enumOf(modularity, PsuModularity.class); }
    @Nullable public Short getLengthMm() { return lengthMm; }
    public Set<PowerConnector> getConnectors() { return Set.copyOf(connectors); }
}
