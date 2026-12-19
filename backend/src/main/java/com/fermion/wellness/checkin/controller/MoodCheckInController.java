package com.fermion.wellness.checkin.controller;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import com.fermion.wellness.checkin.dto.CreateMoodCheckInRequest;
import com.fermion.wellness.checkin.dto.DailyMoodSummary;
import com.fermion.wellness.checkin.dto.MoodCheckInResponse;
import com.fermion.wellness.checkin.service.MoodCheckInService;

import jakarta.validation.Valid;
import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;

/**
 * HTTP layer for mood check-ins: maps URLs to service calls, nothing more.
 *
 * <p>Auth is faked: the caller sends its employee id in the {@code X-Employee-Id} header.
 * A real app would read it from a verified JWT instead.
 */
@RestController
@RequestMapping("/api/v1")
@Validated
public class MoodCheckInController {

    public static final String EMPLOYEE_HEADER = "X-Employee-Id";

    private final MoodCheckInService service;

    public MoodCheckInController(MoodCheckInService service) {
        this.service = service;
    }

    @PostMapping("/checkins")
    @ResponseStatus(HttpStatus.CREATED)
    public MoodCheckInResponse submit(@RequestHeader(EMPLOYEE_HEADER) String employeeId,
            @Valid @RequestBody CreateMoodCheckInRequest request) {
        return service.submit(employeeId, request);
    }

    @GetMapping("/checkins/me")
    public List<MoodCheckInResponse> myHistory(@RequestHeader(EMPLOYEE_HEADER) String employeeId,
            @RequestParam(defaultValue = "30") @Min(1) @Max(365) int days) {
        return service.history(employeeId, days);
    }

    /** Admin: average mood per day across the company. */
    @GetMapping("/admin/checkins/summary")
    public List<DailyMoodSummary> summary(@RequestParam(defaultValue = "14") @Min(1) @Max(365) int days) {
        return service.summary(days);
    }
}
