package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.MotherboardSpec;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MotherboardSpecRepository extends JpaRepository<MotherboardSpec, UUID> {
}
