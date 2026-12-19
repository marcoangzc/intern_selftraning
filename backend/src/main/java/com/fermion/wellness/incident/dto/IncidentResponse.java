package com.fermion.wellness.incident.dto;

import java.time.Instant;

import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.entity.Severity;

public record IncidentResponse(Long id, String employeeId, String title, String description,
        Severity severity, IncidentStatus status, Instant createdAt, Instant updatedAt) {

    public static IncidentResponse from(IncidentReport e) {
        return new IncidentResponse(e.getId(), e.getEmployeeId(), e.getTitle(), e.getDescription(),
                e.getSeverity(), e.getStatus(), e.getCreatedAt(), e.getUpdatedAt());
    }
}
