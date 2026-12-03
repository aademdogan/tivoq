package com.tivoq.catalog.api;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.anyInt;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.verifyNoInteractions;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.tivoq.catalog.internal.CatalogQueryService;
import com.tivoq.catalog.internal.ProductSearchQuery;
import com.tivoq.catalog.internal.ProductSort;
import com.tivoq.shared.error.ResourceNotFoundException;
import com.tivoq.shared.web.PageResponse;
import com.tivoq.support.WebSliceTestConfig;
import java.util.List;
import java.util.UUID;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(CatalogController.class)
@Import(WebSliceTestConfig.class)
@ActiveProfiles("test")
class CatalogControllerTest {

    @Autowired
    MockMvc mvc;

    @MockitoBean
    CatalogQueryService catalog;

    @Test
    void catalogIsPublic() throws Exception {
        when(catalog.listCategories()).thenReturn(List.of(new CategoryResponse("CPU", "İşlemci", true)));
        mvc.perform(get("/api/v1/categories"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$[0].code").value("CPU"));
    }

    @Test
    void passesNormalizedFiltersToService() throws Exception {
        when(catalog.search(any(), anyInt(), anyInt(), any())).thenReturn(new PageResponse<>(List.of(), 0, 20, 0, 0));
        mvc.perform(get("/api/v1/products").param("socket", "lga 1700").param("category", "MOTHERBOARD")
                        .param("sort", "-name"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.totalElements").value(0));
        verify(catalog).search(
                eq(new ProductSearchQuery(com.tivoq.catalog.ProductCategory.MOTHERBOARD, null, null, "LGA1700", null, null)),
                eq(0), eq(20), eq(ProductSort.NAME_DESC));
    }

    @Test
    void rejectsOversizedPage() throws Exception {
        mvc.perform(get("/api/v1/products").param("size", "101"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"))
                .andExpect(jsonPath("$.errors[0].field").value("size"));
        verifyNoInteractions(catalog);
    }

    @Test
    void rejectsUnknownCategoryNamingTheParameter() throws Exception {
        mvc.perform(get("/api/v1/products").param("category", "GRAFIK"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"))
                .andExpect(jsonPath("$.errors[0].field").value("category"));
    }

    @Test
    void rejectsInvalidSocketAndSort() throws Exception {
        mvc.perform(get("/api/v1/products").param("socket", "AM5;drop"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"));
        mvc.perform(get("/api/v1/products").param("sort", "price"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"));
    }

    @Test
    void rejectsMalformedBrandSlug() throws Exception {
        mvc.perform(get("/api/v1/products").param("brand", "AMD Inc"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors[0].field").value("brand"));
    }

    @Test
    void missingProductIs404() throws Exception {
        UUID id = UUID.randomUUID();
        when(catalog.getProduct(id)).thenThrow(new ResourceNotFoundException("Ürün", id));
        mvc.perform(get("/api/v1/products/" + id))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.code").value("RESOURCE_NOT_FOUND"));
    }

    @Test
    void malformedProductIdIs400() throws Exception {
        mvc.perform(get("/api/v1/products/not-a-uuid"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.errors[0].field").value("id"));
    }
}
