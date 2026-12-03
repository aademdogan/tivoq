package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.MemorySpec;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface MemorySpecRepository extends JpaRepository<MemorySpec, UUID> {
}
