package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.CoolerSpec;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CoolerSpecRepository extends JpaRepository<CoolerSpec, UUID> {
}
