package com.fermion.wellness.checkin.entity;

import java.time.Instant;
import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.PrePersist;
import jakarta.persistence.Table;

/**
 * One row in table {@code mood_check_in}: how an employee felt on one day.
 * The table itself is created by Flyway (V1__create_mood_check_in.sql), not by Hibernate.
 */
@Entity
@Table(name = "mood_check_in")
public class MoodCheckIn {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(name = "employee_id", nullable = false)
    private String employeeId;

    /** 1 = very bad ... 5 = very good. */
    @Column(nullable = false)
    private int mood;

    @Column(length = 500)
    private String note;

    @Column(name = "check_in_date", nullable = false)
    private LocalDate checkInDate;

    @Column(name = "created_at", nullable = false)
    private Instant createdAt;

    /** JPA needs a no-arg constructor. */
    protected MoodCheckIn() {
    }

    public MoodCheckIn(String employeeId, int mood, String note, LocalDate checkInDate) {
        this.employeeId = employeeId;
        this.mood = mood;
        this.note = note;
        this.checkInDate = checkInDate;
    }

    @PrePersist
    void onCreate() {
        this.createdAt = Instant.now();
    }

    public Long getId() { return id; }
    public String getEmployeeId() { return employeeId; }
    public int getMood() { return mood; }
    public String getNote() { return note; }
    public LocalDate getCheckInDate() { return checkInDate; }
    public Instant getCreatedAt() { return createdAt; }
}
