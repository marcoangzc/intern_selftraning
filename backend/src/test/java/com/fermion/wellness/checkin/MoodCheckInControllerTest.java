package com.fermion.wellness.checkin;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.when;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.post;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.jsonPath;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.status;

import java.time.Instant;
import java.time.LocalDate;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import com.fermion.wellness.checkin.controller.MoodCheckInController;
import com.fermion.wellness.checkin.dto.MoodCheckInResponse;
import com.fermion.wellness.checkin.service.MoodCheckInService;
import com.fermion.wellness.common.exception.BusinessRuleException;

/**
 * Web-layer slice test: starts only the MVC part of Spring (controller, validation,
 * exception handler). The service is replaced by a mock.
 */
@WebMvcTest(MoodCheckInController.class)
class MoodCheckInControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private MoodCheckInService service;

    @Test
    void submit_returns201WithBody() throws Exception {
        when(service.submit(eq("emp-001"), any())).thenReturn(new MoodCheckInResponse(
                1L, "emp-001", 4, "fine", LocalDate.of(2026, 1, 15), Instant.parse("2026-01-15T02:00:00Z")));

        mockMvc.perform(post("/api/v1/checkins")
                        .header("X-Employee-Id", "emp-001")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mood\":4,\"note\":\"fine\"}"))
                .andExpect(status().isCreated())
                .andExpect(jsonPath("$.mood").value(4))
                .andExpect(jsonPath("$.checkInDate").value("2026-01-15"));
    }

    @Test
    void submit_returns400WhenMoodOutOfRange() throws Exception {
        mockMvc.perform(post("/api/v1/checkins")
                        .header("X-Employee-Id", "emp-001")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mood\":9}"))
                .andExpect(status().isBadRequest())
                .andExpect(jsonPath("$.fieldErrors.mood").value("mood must be between 1 and 5"));
    }

    @Test
    void submit_returns400WhenHeaderMissing() throws Exception {
        mockMvc.perform(post("/api/v1/checkins")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mood\":3}"))
                .andExpect(status().isBadRequest());
    }

    @Test
    void submit_returns409OnDuplicate() throws Exception {
        when(service.submit(eq("emp-001"), any()))
                .thenThrow(new BusinessRuleException("You have already checked in today"));

        mockMvc.perform(post("/api/v1/checkins")
                        .header("X-Employee-Id", "emp-001")
                        .contentType(MediaType.APPLICATION_JSON)
                        .content("{\"mood\":3}"))
                .andExpect(status().isConflict())
                .andExpect(jsonPath("$.message").value("You have already checked in today"));
    }
}
