package com.tivoq.catalog.spec;

public enum RadiatorPosition {
    FRONT("Ön"), TOP("Üst"), REAR("Arka"), SIDE("Yan"), BOTTOM("Alt");

    private final String label;

    RadiatorPosition(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
