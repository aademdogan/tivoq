package com.tivoq.catalog.domain;

import com.tivoq.catalog.spec.RadiatorPosition;
import jakarta.persistence.Column;
import jakarta.persistence.Embeddable;
import jakarta.persistence.EnumType;
import jakarta.persistence.Enumerated;

@Embeddable
public class RadiatorMount {

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private RadiatorPosition position;

    @Column(name = "max_size_mm", nullable = false)
    private short maxSizeMm;

    protected RadiatorMount() {
    }

    public RadiatorPosition getPosition() {
        return position;
    }

    public short getMaxSizeMm() {
        return maxSizeMm;
    }
}
