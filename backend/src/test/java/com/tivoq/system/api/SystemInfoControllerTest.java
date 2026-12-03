package com.tivoq.system.api;

import static org.hamcrest.Matchers.matchesPattern;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.header;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import com.tivoq.support.WebSliceTestConfig;
import com.tivoq.shared.web.RequestIdFilter;
import com.tivoq.system.SystemProperties;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.context.properties.EnableConfigurationProperties;
import org.springframework.boot.test.autoconfigure.web.servlet.WebMvcTest;
import org.springframework.context.annotation.Import;
import org.springframework.test.context.ActiveProfiles;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(SystemInfoController.class)
@Import(WebSliceTestConfig.class)
@EnableConfigurationProperties(SystemProperties.class)
@ActiveProfiles("test")
class SystemInfoControllerTest {

    @Autowired
    MockMvc mvc;

    @Test
    void returnsSystemInfoAnonymously() throws Exception {
        mvc.perform(get("/api/v1/system/info"))
                .andExpect(status().isOk())
                .andExpect(jsonPath("$.name").value("Tivoq"))
                .andExpect(jsonPath("$.apiVersion").value("v1"))
                .andExpect(jsonPath("$.minSupportedClientVersion").value("0.1.0"))
                .andExpect(jsonPath("$.serverTime").value("2026-12-03T10:15:30Z"));
    }

    @Test
    void echoesSafeClientRequestId() throws Exception {
        mvc.perform(get("/api/v1/system/info").header(RequestIdFilter.HEADER, "mobile-0000-abcd"))
                .andExpect(header().string(RequestIdFilter.HEADER, "mobile-0000-abcd"));
    }

    @Test
    void generatesRequestIdWhenMissing() throws Exception {
        mvc.perform(get("/api/v1/system/info"))
                .andExpect(header().string(RequestIdFilter.HEADER, matchesPattern("[0-9a-f-]{36}")));
    }
}
