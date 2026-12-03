package com.tivoq.catalog.spec;

public enum StorageFormFactor {
    M2_2230("M.2 2230"), M2_2242("M.2 2242"), M2_2280("M.2 2280"), M2_22110("M.2 22110"),
    SATA_2_5("2,5\" SATA"), SATA_3_5("3,5\" SATA");

    private final String label;

    StorageFormFactor(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
