package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.CaseSpec;
import java.util.Collection;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CaseSpecRepository extends JpaRepository<CaseSpec, UUID> {

    /** Koleksiyonu aynı sorguda yükler (toplu yüklemede N+1 olmaz). */
    @EntityGraph(attributePaths = "radiatorMounts")
    List<CaseSpec> findByProductIdIn(Collection<UUID> ids);
}
