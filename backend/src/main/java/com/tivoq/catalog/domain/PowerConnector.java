package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.PowerConnectorType;
import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;

@Embeddable
public class PowerConnector {

    @Enumerated(EnumType.STRING)
    @Column(name = "connector_type", nullable = false)
    private PowerConnectorType type;

    @Column(nullable = false)
    private short quantity;

    protected PowerConnector() {
    }

    public PowerConnectorType getType() {
        return type;
    }

    public short getQuantity() {
        return quantity;
    }
}
