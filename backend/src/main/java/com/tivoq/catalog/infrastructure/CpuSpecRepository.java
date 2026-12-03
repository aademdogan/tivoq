package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.CpuSpec;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CpuSpecRepository extends JpaRepository<CpuSpec, UUID> {
}
