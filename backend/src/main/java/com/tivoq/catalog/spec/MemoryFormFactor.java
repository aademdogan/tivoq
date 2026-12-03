package com.tivoq.catalog.spec;

public enum MemoryFormFactor {
    DIMM("DIMM (masaüstü)"), SODIMM("SO-DIMM (dizüstü)");

    private final String label;

    MemoryFormFactor(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
