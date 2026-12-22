package com.fermion.wellness.incident.controller;

import static com.fermion.wellness.checkin.controller.MoodCheckInController.EMPLOYEE_HEADER;

import java.util.List;

import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PatchMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestHeader;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseStatus;
import org.springframework.web.bind.annotation.RestController;

import com.fermion.wellness.common.validation.ValidEmployeeId;
import com.fermion.wellness.incident.dto.CreateIncidentRequest;
import com.fermion.wellness.incident.dto.IncidentResponse;
import com.fermion.wellness.incident.dto.UpdateIncidentStatusRequest;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.service.IncidentService;

import jakarta.validation.Valid;

/** Employee endpoints under /incidents, admin endpoints under /admin/incidents. */
@RestController
@RequestMapping("/api/v1")
public class IncidentController {

    private final IncidentService service;

    public IncidentController(IncidentService service) {
        this.service = service;
    }

    @PostMapping("/incidents")
    @ResponseStatus(HttpStatus.CREATED)
    public IncidentResponse report(@RequestHeader(EMPLOYEE_HEADER) @ValidEmployeeId String employeeId,
            @Valid @RequestBody CreateIncidentRequest request) {
        return service.report(employeeId, request);
    }

    @GetMapping("/incidents/me")
    public List<IncidentResponse> myReports(@RequestHeader(EMPLOYEE_HEADER) @ValidEmployeeId String employeeId) {
        return service.myReports(employeeId);
    }

    @GetMapping("/admin/incidents")
    public List<IncidentResponse> allReports(@RequestParam(required = false) IncidentStatus status) {
        return service.allReports(status);
    }

    @PatchMapping("/admin/incidents/{id}/status")
    public IncidentResponse updateStatus(@PathVariable Long id,
            @Valid @RequestBody UpdateIncidentStatusRequest request) {
        return service.updateStatus(id, request.status());
    }
}
