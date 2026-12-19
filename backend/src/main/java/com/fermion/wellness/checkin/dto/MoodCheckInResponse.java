package com.fermion.wellness.checkin.dto;

import java.time.Instant;
import java.time.LocalDate;

import com.fermion.wellness.checkin.entity.MoodCheckIn;

/**
 * What the API sends back. We never return the entity directly, so the database
 * shape can change without breaking the mobile app.
 */
public record MoodCheckInResponse(Long id, String employeeId, int mood, String note,
        LocalDate checkInDate, Instant createdAt) {

    public static MoodCheckInResponse from(MoodCheckIn entity) {
        return new MoodCheckInResponse(entity.getId(), entity.getEmployeeId(), entity.getMood(),
                entity.getNote(), entity.getCheckInDate(), entity.getCreatedAt());
    }
}
