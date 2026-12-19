package com.fermion.wellness.checkin.dto;

import java.time.LocalDate;

/** One point on the admin mood chart: average mood of all employees on a date. */
public record DailyMoodSummary(LocalDate date, Double averageMood, Long checkInCount) {
}
