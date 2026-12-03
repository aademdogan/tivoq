package com.tivoq.catalog.spec;

public enum MotherboardFormFactor {
    E_ATX("E-ATX"), ATX("ATX"), MICRO_ATX("Micro-ATX"), MINI_ITX("Mini-ITX");

    private final String label;

    MotherboardFormFactor(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
