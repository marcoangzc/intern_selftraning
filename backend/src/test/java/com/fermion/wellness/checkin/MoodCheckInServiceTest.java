package com.fermion.wellness.checkin;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.time.Clock;
import java.time.Instant;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.List;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.fermion.wellness.checkin.dto.CreateMoodCheckInRequest;
import com.fermion.wellness.checkin.dto.MoodCheckInResponse;
import com.fermion.wellness.checkin.entity.MoodCheckIn;
import com.fermion.wellness.checkin.repository.MoodCheckInRepository;
import com.fermion.wellness.checkin.service.MoodCheckInService;
import com.fermion.wellness.common.exception.BusinessRuleException;

/**
 * Pure unit test: no Spring, no database. The repository is a Mockito mock
 * and the clock is fixed to 2026-01-15.
 */
@ExtendWith(MockitoExtension.class)
class MoodCheckInServiceTest {

    private static final LocalDate TODAY = LocalDate.of(2026, 1, 15);

    @Mock
    private MoodCheckInRepository repository;

    private MoodCheckInService service;

    @BeforeEach
    void setUp() {
        Clock fixed = Clock.fixed(Instant.parse("2026-01-15T02:00:00Z"), ZoneOffset.UTC);
        service = new MoodCheckInService(repository, fixed);
    }

    @Test
    void submit_savesCheckInForToday() {
        when(repository.existsByEmployeeIdAndCheckInDate("emp-001", TODAY)).thenReturn(false);
        when(repository.save(any(MoodCheckIn.class))).thenAnswer(inv -> inv.getArgument(0));

        MoodCheckInResponse result = service.submit("emp-001", new CreateMoodCheckInRequest(4, "ok"));

        assertThat(result.mood()).isEqualTo(4);
        assertThat(result.checkInDate()).isEqualTo(TODAY);
        assertThat(result.employeeId()).isEqualTo("emp-001");
    }

    @Test
    void submit_rejectsSecondCheckInOnSameDay() {
        when(repository.existsByEmployeeIdAndCheckInDate("emp-001", TODAY)).thenReturn(true);

        assertThatThrownBy(() -> service.submit("emp-001", new CreateMoodCheckInRequest(3, null)))
                .isInstanceOf(BusinessRuleException.class)
                .hasMessageContaining("already checked in");
        verify(repository, never()).save(any());
    }

    @Test
    void history_queriesFromStartOfWindow() {
        // days = 7 -> today and the 6 days before it
        when(repository.findByEmployeeIdAndCheckInDateGreaterThanEqualOrderByCheckInDateDesc(
                "emp-001", LocalDate.of(2026, 1, 9)))
                .thenReturn(List.of(new MoodCheckIn("emp-001", 5, null, TODAY)));

        List<MoodCheckInResponse> result = service.history("emp-001", 7);

        assertThat(result).hasSize(1);
        assertThat(result.getFirst().mood()).isEqualTo(5);
    }
}
