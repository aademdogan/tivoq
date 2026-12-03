package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.StorageFormFactor;
import com.tivoq.catalog.spec.StorageInterface;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Table;
import org.springframework.lang.Nullable;

@Entity
@Table(name = "storage_specs")
public class StorageSpec extends AbstractSpec {

    @Column(name = "form_factor")
    private String formFactor;
    @Column(name = "interface")
    private String storageInterface;
    @Column(name = "pcie_generation")
    private Short pcieGeneration;
    @Column(name = "capacity_gb")
    private Integer capacityGb;
    private Short rpm;

    protected StorageSpec() {
    }

    @Nullable public StorageFormFactor getFormFactor() { return enumOf(formFactor, StorageFormFactor.class); }
    @Nullable public StorageInterface getStorageInterface() { return enumOf(storageInterface, StorageInterface.class); }
    @Nullable public Short getPcieGeneration() { return pcieGeneration; }
    @Nullable public Integer getCapacityGb() { return capacityGb; }
    @Nullable public Short getRpm() { return rpm; }
}
