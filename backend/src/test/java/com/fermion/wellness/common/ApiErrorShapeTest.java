package com.fermion.wellness.common;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.delete;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import org.springframework.test.web.servlet.request.MockHttpServletRequestBuilder;

import com.fermion.wellness.checkin.service.MoodCheckInService;
import com.fermion.wellness.incident.service.IncidentService;

/**
 * Whatever goes wrong, the client must get our ApiError JSON (with a {@code message}),
 * because Flutter and React both read that field. Loads all controllers, mocks the services.
 */
@WebMvcTest
class ApiErrorShapeTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private MoodCheckInService checkInService;

    @MockitoBean
    private IncidentService incidentService;

    private void expectApiError(MockHttpServletRequestBuilder request, int expectedStatus) throws Exception {
        mockMvc.perform(request)
                .andExpect(status().is(expectedStatus))
                .andExpect(jsonPath("$.status").value(expectedStatus))
                .andExpect(jsonPath("$.message").isNotEmpty())
                .andExpect(jsonPath("$.fieldErrors").isMap());
    }

    @Test
    void daysOutOfRange_is400() throws Exception {
        mockMvc.perform(get("/api/v1/admin/checkins/summary?days=0"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.message").value("Validation failed"))
                .andExpect(jsonPath("$.fieldErrors.days").value("days must be between 1 and 365"));
    }

    @Test
    void daysNotANumber_is400() throws Exception {
        expectApiError(get("/api/v1/admin/checkins/summary?days=abc"), 400);
    }

    @Test
    void unknownStatusFilter_is400() throws Exception {
        expectApiError(get("/api/v1/admin/incidents?status=NOPE"), 400);
    }

    @Test
    void malformedJson_is400() throws Exception {
        expectApiError(post("/api/v1/checkins").header("X-Employee-Id", "emp-001")
                .contentType(MediaType.APPLICATION_JSON).content("{oops"), 400);
    }

    @Test
    void blankEmployeeId_is400() throws Exception {
        expectApiError(get("/api/v1/incidents/me").header("X-Employee-Id", "  "), 400);
    }

    @Test
    void employeeIdLongerThanColumn_is400() throws Exception {
        expectApiError(get("/api/v1/checkins/me").header("X-Employee-Id", "x".repeat(65)), 400);
    }

    @Test
    void unknownPath_is404() throws Exception {
        expectApiError(get("/api/v1/nope"), 404);
    }

    @Test
    void wrongMethod_is405() throws Exception {
        expectApiError(delete("/api/v1/checkins"), 405);
    }

    @Test
    void unexpectedException_is500WithoutLeakingDetails() throws Exception {
        when(incidentService.allReports(any())).thenThrow(new IllegalStateException("secret table name"));

        mockMvc.perform(get("/api/v1/admin/incidents"))
                .andExpect(status().isInternalServerError())
                .andExpect(jsonPath("$.message").value("Something went wrong on the server"));
    }
}
