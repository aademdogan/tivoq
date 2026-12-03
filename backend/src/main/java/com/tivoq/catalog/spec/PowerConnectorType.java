package com.tivoq.catalog.spec;

public enum PowerConnectorType {
    PCIE_6PIN("6-pin PCIe"), PCIE_8PIN("8-pin PCIe"), PCIE_12VHPWR("12VHPWR (16-pin)"), PCIE_12V_2X6("12V-2x6 (16-pin)");

    private final String label;

    PowerConnectorType(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
