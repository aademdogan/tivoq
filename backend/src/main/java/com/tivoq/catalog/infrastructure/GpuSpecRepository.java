package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.GpuSpec;
import java.util.Collection;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

public interface GpuSpecRepository extends JpaRepository<GpuSpec, UUID> {

    /** Koleksiyonu aynı sorguda yükler (toplu yüklemede N+1 olmaz). */
    @EntityGraph(attributePaths = "powerConnectors")
    List<GpuSpec> findByProductIdIn(Collection<UUID> ids);
}
