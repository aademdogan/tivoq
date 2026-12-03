package com.tivoq.catalog.spec;

public enum PsuModularity {
    NON_MODULAR("Modüler değil"), SEMI_MODULAR("Yarı modüler"), FULL_MODULAR("Tam modüler");

    private final String label;

    PsuModularity(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
