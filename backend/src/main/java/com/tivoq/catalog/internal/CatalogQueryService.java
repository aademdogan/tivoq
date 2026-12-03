package com.tivoq.catalog.internal;

import static com.tivoq.catalog.infrastructure.ProductSpecifications.brandSlug;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.fetchBrand;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.hasStatus;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.inCategory;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.matchesText;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.memoryType;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.motherboardFormFactor;
import static com.tivoq.catalog.infrastructure.ProductSpecifications.socket;

import com.tivoq.catalog.ProductCategory;
import com.tivoq.catalog.api.BrandResponse;
import com.tivoq.catalog.api.CategoryResponse;
import com.tivoq.catalog.api.ProductDetailResponse;
import com.tivoq.catalog.api.ProductSummaryResponse;
import com.tivoq.catalog.domain.AbstractSpec;
import com.tivoq.catalog.domain.Brand;
import com.tivoq.catalog.domain.Product;
import com.tivoq.catalog.domain.ProductStatus;
import com.tivoq.catalog.infrastructure.BrandRepository;
import com.tivoq.catalog.infrastructure.CategoryRepository;
import com.tivoq.catalog.infrastructure.ProductRepository;
import com.tivoq.shared.error.ResourceNotFoundException;
import com.tivoq.shared.web.PageResponse;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.springframework.cache.annotation.Cacheable;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.jpa.domain.Specification;
import org.springframework.lang.Nullable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.util.StringUtils;

/** Katalog okuma işlemleri. Yalnızca yayımlanmış (DRAFT olmayan) ürünler dışarıya açılır. */
@Service
@Transactional(readOnly = true)
public class CatalogQueryService {

    private final CategoryRepository categories;
    private final BrandRepository brands;
    private final ProductRepository products;
    private final SpecLoader specLoader;
    private final SpecPresenter presenter;

    CatalogQueryService(CategoryRepository categories, BrandRepository brands, ProductRepository products,
                        SpecLoader specLoader, SpecPresenter presenter) {
        this.categories = categories;
        this.brands = brands;
        this.products = products;
        this.specLoader = specLoader;
        this.presenter = presenter;
    }

    public List<CategoryResponse> listCategories() {
        return categories.findAllByOrderBySortOrderAsc().stream()
                .map(c -> new CategoryResponse(c.getCode(), c.getName(), c.isBuildComponent()))
                .toList();
    }

    public List<BrandResponse> listBrands(@Nullable ProductCategory category) {
        List<Brand> result = category == null
                ? brands.findWithProducts(ProductStatus.ACTIVE)
                : brands.findWithProductsInCategory(ProductStatus.ACTIVE, category);
        return result.stream().map(CatalogQueryService::toBrand).toList();
    }

    public PageResponse<ProductSummaryResponse> search(ProductSearchQuery query, int page, int size, ProductSort sort) {
        Specification<Product> spec = Specification.allOf(hasStatus(ProductStatus.ACTIVE), fetchBrand());
        if (query.category() != null) {
            spec = spec.and(inCategory(query.category()));
        }
        if (StringUtils.hasText(query.brandSlug())) {
            spec = spec.and(brandSlug(query.brandSlug()));
        }
        if (StringUtils.hasText(query.text())) {
            spec = spec.and(matchesText(query.text()));
        }
        if (query.socket() != null) {
            spec = spec.and(socket(query.socket()));
        }
        if (query.memoryType() != null) {
            spec = spec.and(memoryType(query.memoryType()));
        }
        if (query.formFactor() != null) {
            spec = spec.and(motherboardFormFactor(query.formFactor()));
        }

        Page<Product> result = products.findAll(spec, PageRequest.of(page, size, sort.sort()));
        Map<UUID, AbstractSpec> specs = specLoader.loadAll(result.getContent());
        return PageResponse.of(result, p -> toSummary(p, specs.get(p.getId())));
    }

    @Cacheable(cacheNames = CatalogCaches.PRODUCT_DETAIL, key = "#id")
    public ProductDetailResponse getProduct(UUID id) {
        Product product = products.findWithDetailsById(id)
                .filter(p -> p.getStatus() != ProductStatus.DRAFT)
                .orElseThrow(() -> new ResourceNotFoundException("Ürün", id));
        AbstractSpec spec = specLoader.load(product.getCategory(), id).orElse(null);
        SpecSheet sheet = presenter.present(product.getCategory(), spec);
        String categoryName = categories.findById(product.getCategory().name())
                .map(com.tivoq.catalog.domain.Category::getName)
                .orElse(product.getCategory().name());

        return new ProductDetailResponse(
                product.getId(),
                product.getSlug(),
                product.getCategory().name(),
                categoryName,
                toBrand(product.getBrand()),
                product.getName(),
                product.getModel(),
                product.getVariant(),
                product.getImageUrl(),
                product.getStatus().name(),
                product.isDemo(),
                product.getIdentifiers().stream()
                        .sorted(Comparator.comparing((com.tivoq.catalog.domain.ProductIdentifier i) -> i.getType())
                                .thenComparing(com.tivoq.catalog.domain.ProductIdentifier::getValue))
                        .map(i -> new ProductDetailResponse.Identifier(i.getType().name(), i.getValue()))
                        .toList(),
                sheet.groups(),
                sheet.missingCritical(),
                product.getExtraSpecs(),
                new ProductDetailResponse.Provenance(
                        product.getDataSource(),
                        spec == null ? null : spec.getSpecSource(),
                        spec == null ? null : spec.getVerifiedAt(),
                        spec == null ? null : spec.getVerifiedBy(),
                        spec != null && spec.getVerifiedAt() != null),
                product.getUpdatedAt());
    }

    private ProductSummaryResponse toSummary(Product p, @Nullable AbstractSpec spec) {
        return new ProductSummaryResponse(
                p.getId(), p.getSlug(), p.getCategory().name(), toBrand(p.getBrand()),
                p.getName(), p.getModel(), p.getVariant(), p.getImageUrl(),
                presenter.present(p.getCategory(), spec).keySpecs(),
                p.isDemo());
    }

    private static BrandResponse toBrand(Brand b) {
        return new BrandResponse(b.getId(), b.getName(), b.getSlug());
    }
}
