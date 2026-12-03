package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.StorageSpec;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;

public interface StorageSpecRepository extends JpaRepository<StorageSpec, UUID> {
}
