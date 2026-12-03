package com.tivoq.shared.error;

import static org.hamcrest.Matchers.containsString;
import static org.hamcrest.Matchers.not;
import static org.hamcrest.Matchers.notNullValue;
import static org.springframework.security.test.web.servlet.request.SecurityMockMvcRequestPostProcessors.jwt;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.content;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.tivoq.support.WebSliceTestConfig;
import jakarta.validation.Valid;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.Positive;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.http.MediaType;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@WebMvcTest(ApiErrorHandlingTest.ProbeController.class)
@Import({WebSliceTestConfig.class, GlobalExceptionHandler.class, ApiErrorHandlingTest.ProbeController.class})
@ActiveProfiles("test")
class ApiErrorHandlingTest {

    @Autowired
    MockMvc mvc;

    @Test
    void businessNotFoundBecomesProblemDetail() throws Exception {
        mvc.perform(get("/api/v1/probe/products/42").with(jwt()))
                .andExpect(status().isNotFound())
                .andExpect(content().contentTypeCompatibleWith(MediaType.APPLICATION_PROBLEM_JSON))
                .andExpect(jsonPath("$.code").value("RESOURCE_NOT_FOUND"))
                .andExpect(jsonPath("$.type").value("urn:tivoq:error:resource-not-found"))
                .andExpect(jsonPath("$.detail").value("Ürün bulunamadı: 42"))
                .andExpect(jsonPath("$.requestId", notNullValue()));
    }

    @Test
    void invalidBodyListsFieldErrors() throws Exception {
        mvc.perform(post("/api/v1/probe/builds").with(jwt())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"name\":\"\",\"budget\":-5}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("VALIDATION_FAILED"))
                .andExpect(jsonPath("$.errors.length()").value(2))
                .andExpect(jsonPath("$.errors[?(@.field == 'name')]").exists())
                .andExpect(jsonPath("$.errors[?(@.field == 'budget')]").exists());
    }

    @Test
    void malformedJsonDoesNotLeakParserDetails() throws Exception {
        mvc.perform(post("/api/v1/probe/builds").with(jwt())
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{not json"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.code").value("MALFORMED_REQUEST"))
                .andExpect(jsonPath("$.detail", not(containsString("Jackson"))))
                .andExpect(jsonPath("$.detail", not(containsString("JSON parse"))));
    }

    @Test
    void unexpectedErrorsHideInternalMessage() throws Exception {
        mvc.perform(get("/api/v1/probe/boom").with(jwt()))
                .andExpect(status().isInternalServerError())
                .andExpect(jsonPath("$.code").value("INTERNAL_ERROR"))
                .andExpect(jsonPath("$.detail", not(containsString("password"))))
                .andExpect(jsonPath("$.requestId", notNullValue()));
    }

    @Test
    void unsupportedMethodUsesTivoqFormat() throws Exception {
        mvc.perform(post("/api/v1/probe/boom").with(jwt()))
                .andExpect(status().isMethodNotAllowed())
                .andExpect(jsonPath("$.code").value("METHOD_NOT_ALLOWED"));
    }

    @Test
    void unknownEndpointReturnsNotFoundProblem() throws Exception {
        mvc.perform(get("/api/v1/probe/does-not-exist/x/y").with(jwt()))
                .andExpect(status().isNotFound())
                .andExpect(jsonPath("$.code").value("RESOURCE_NOT_FOUND"));
    }

    record CreateProbeRequest(@NotBlank String name, @Positive Integer budget) {
    }

    @RestController
    static class ProbeController {

        @GetMapping("/api/v1/probe/products/{id}")
        String product(@PathVariable String id) {
            throw new ResourceNotFoundException("Ürün", id);
        }

        @PostMapping("/api/v1/probe/builds")
        String create(@Valid @RequestBody CreateProbeRequest request) {
            return "ok";
        }

        @GetMapping("/api/v1/probe/boom")
        String boom() {
            throw new IllegalStateException("db password=hunter2 connection refused");
        }
    }
}
