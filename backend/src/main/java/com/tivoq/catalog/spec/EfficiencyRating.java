package com.tivoq.catalog.spec;

public enum EfficiencyRating {
    NONE("Sertifikasız"), WHITE("80 PLUS"), BRONZE("80 PLUS Bronze"), SILVER("80 PLUS Silver"),
    GOLD("80 PLUS Gold"), PLATINUM("80 PLUS Platinum"), TITANIUM("80 PLUS Titanium");

    private final String label;

    EfficiencyRating(String label) {
        this.label = label;
    }

    public String label() {
        return label;
    }
}
