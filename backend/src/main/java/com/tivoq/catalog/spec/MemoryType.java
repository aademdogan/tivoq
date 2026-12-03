package com.tivoq.catalog.spec;

public enum MemoryType {
    DDR3, DDR4, DDR5;

    public String label() {
        return name();
    }
}
