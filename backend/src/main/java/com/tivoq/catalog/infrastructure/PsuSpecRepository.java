package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.PsuSpec;
import java.util.Collection;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

public interface PsuSpecRepository extends JpaRepository<PsuSpec, UUID> {

    /** Koleksiyonu aynı sorguda yükler (toplu yüklemede N+1 olmaz). */
    @EntityGraph(attributePaths = "connectors")
    List<PsuSpec> findByProductIdIn(Collection<UUID> ids);
}
