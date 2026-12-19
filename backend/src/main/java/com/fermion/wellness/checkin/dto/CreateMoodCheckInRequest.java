package com.fermion.wellness.checkin.dto;

import jakarta.validation.constraints.Max;
import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

/**
 * Request body for {@code POST /api/v1/checkins}.
 * The annotations are checked by {@code @Valid} in the controller before the service runs.
 */
public record CreateMoodCheckInRequest(
        @NotNull(message = "mood is required")
        @Min(value = 1, message = "mood must be between 1 and 5")
        @Max(value = 5, message = "mood must be between 1 and 5")
        Integer mood,

        @Size(max = 500, message = "note must be at most 500 characters")
        String note) {
}
