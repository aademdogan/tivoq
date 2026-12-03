package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.domain.Category;
import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;

public interface CategoryRepository extends JpaRepository<Category, String> {

    List<Category> findAllByOrderBySortOrderAsc();
}
