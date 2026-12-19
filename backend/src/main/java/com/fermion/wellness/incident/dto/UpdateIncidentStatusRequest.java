package com.fermion.wellness.incident.dto;

import com.fermion.wellness.incident.entity.IncidentStatus;

import jakarta.validation.constraints.NotNull;

/** Request body for {@code PATCH /api/v1/admin/incidents/{id}/status}. */
public record UpdateIncidentStatusRequest(@NotNull(message = "status is required") IncidentStatus status) {
}
