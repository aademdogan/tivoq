package com.tivoq.catalog.infrastructure;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.domain.Brand;
import com.tivoq.catalog.domain.ProductStatus;
import java.util.List;
import java.util.UUID;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

public interface BrandRepository extends JpaRepository<Brand, UUID> {

    /** Yalnızca belirtilen durumda ürünü olan markalar (boş marka listesi filtrede gösterilmez). */
    @Query("""
            select distinct b from Product p join p.brand b
            where p.status = :status
            order by b.name""")
    List<Brand> findWithProducts(ProductStatus status);

    @Query("""
            select distinct b from Product p join p.brand b
            where p.status = :status and p.category = :category
            order by b.name""")
    List<Brand> findWithProductsInCategory(ProductStatus status, ProductCategory category);
}
