package com.tivoq.catalog.spec;

public enum PsuFormFactor {
    ATX("ATX"), SFX("SFX"), SFX_L("SFX-L");

    private final String label;

    PsuFormFactor(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
