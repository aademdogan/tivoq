package com.tivoq.catalog.spec;

public enum StorageInterface {
    NVME("NVMe"), SATA("SATA");

    private final String label;

    StorageInterface(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
