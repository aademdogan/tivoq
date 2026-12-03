package com.tivoq.shared.web;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.UUID;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.NullAndEmptySource;
import org.junit.jupiter.params.provider.ValueSource;
import org.slf4j.MDC;
import org.junit.jupiter.api.Test;
import org.springframework.mock.web.MockFilterChain;
import org.springframework.mock.web.MockHttpServletRequest;
import org.springframework.mock.web.MockHttpServletResponse;

class RequestIdFilterTest {

    @ParameterizedTest
    @ValueSource(strings = {"abc12345", "req-2026.12.03_x", "0123456789abcdef0123456789abcdef"})
    void keepsSafeIncomingIds(String incoming) {
        assertThat(RequestIdFilter.resolve(incoming)).isEqualTo(incoming);
    }

    @ParameterizedTest
    @NullAndEmptySource
    @ValueSource(strings = {"short", "has space inside", "inject\nFAKE LOG LINE", "<script>alert(1)</script>",
            "this-id-is-way-too-long-0123456789-0123456789-0123456789-0123456789"})
    void replacesMissingOrUnsafeIdsWithUuid(String incoming) {
        String resolved = RequestIdFilter.resolve(incoming);
        assertThat(resolved).isNotEqualTo(incoming);
        assertThat(UUID.fromString(resolved)).isNotNull();
    }

    @Test
    void exposesIdDuringRequestAndClearsMdcAfterwards() throws Exception {
        var request = new MockHttpServletRequest("GET", "/api/v1/system/info");
        request.addHeader(RequestIdFilter.HEADER, "client-req-0001");
        var response = new MockHttpServletResponse();
        String[] seenInChain = new String[1];

        new RequestIdFilter().doFilter(request, response, new MockFilterChain() {
            @Override
            public void doFilter(jakarta.servlet.ServletRequest req, jakarta.servlet.ServletResponse res) {
                seenInChain[0] = RequestIdFilter.currentRequestId();
            }
        });

        assertThat(seenInChain[0]).isEqualTo("client-req-0001");
        assertThat(response.getHeader(RequestIdFilter.HEADER)).isEqualTo("client-req-0001");
        assertThat(MDC.get(RequestIdFilter.MDC_KEY)).isNull();
    }
}
