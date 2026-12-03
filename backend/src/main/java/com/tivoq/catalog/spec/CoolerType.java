package com.tivoq.catalog.spec;

public enum CoolerType {
    AIR("Hava soğutma"), AIO("Sıvı soğutma (AIO)");

    private final String label;

    CoolerType(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
