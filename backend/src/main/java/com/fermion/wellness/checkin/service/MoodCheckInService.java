package com.fermion.wellness.checkin.service;

import java.time.Clock;
import java.time.LocalDate;
import java.util.List;

import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.fermion.wellness.checkin.dto.CreateMoodCheckInRequest;
import com.fermion.wellness.checkin.dto.DailyMoodSummary;
import com.fermion.wellness.checkin.dto.MoodCheckInResponse;
import com.fermion.wellness.checkin.entity.MoodCheckIn;
import com.fermion.wellness.checkin.repository.MoodCheckInRepository;
import com.fermion.wellness.common.exception.BusinessRuleException;

/**
 * Business logic for mood check-ins. The controller only handles HTTP; all rules live here.
 */
@Service
public class MoodCheckInService {

    private final MoodCheckInRepository repository;
    private final Clock clock;

    public MoodCheckInService(MoodCheckInRepository repository, Clock clock) {
        this.repository = repository;
        this.clock = clock;
    }

    /** Rule: one check-in per employee per day. */
    @Transactional
    public MoodCheckInResponse submit(String employeeId, CreateMoodCheckInRequest request) {
        LocalDate today = LocalDate.now(clock);
        if (repository.existsByEmployeeIdAndCheckInDate(employeeId, today)) {
            throw alreadyCheckedIn();
        }
        try {
            MoodCheckIn saved = repository.save(new MoodCheckIn(employeeId, request.mood(), request.note(), today));
            return MoodCheckInResponse.from(saved);
        } catch (DataIntegrityViolationException e) {
            // Two requests at the same moment both passed the check above. The UNIQUE constraint
            // rejected this one. (An IDENTITY id makes save() INSERT immediately, so we catch it here.)
            throw alreadyCheckedIn();
        }
    }

    private static BusinessRuleException alreadyCheckedIn() {
        return new BusinessRuleException("You have already checked in today");
    }

    /** Check-ins of the last {@code days} days (today included), newest first. */
    @Transactional(readOnly = true)
    public List<MoodCheckInResponse> history(String employeeId, int days) {
        LocalDate from = LocalDate.now(clock).minusDays(days - 1L);
        return repository
                .findByEmployeeIdAndCheckInDateGreaterThanEqualOrderByCheckInDateDesc(employeeId, from)
                .stream()
                .map(MoodCheckInResponse::from)
                .toList();
    }

    @Transactional(readOnly = true)
    public List<DailyMoodSummary> summary(int days) {
        return repository.summarizeSince(LocalDate.now(clock).minusDays(days - 1L));
    }
}
