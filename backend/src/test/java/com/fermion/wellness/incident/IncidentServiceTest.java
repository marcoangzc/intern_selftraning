package com.fermion.wellness.incident;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.when;

import java.util.Optional;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import com.fermion.wellness.common.exception.BusinessRuleException;
import com.fermion.wellness.common.exception.ResourceNotFoundException;
import com.fermion.wellness.incident.dto.CreateIncidentRequest;
import com.fermion.wellness.incident.dto.IncidentResponse;
import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.entity.Severity;
import com.fermion.wellness.incident.repository.IncidentReportRepository;
import com.fermion.wellness.incident.service.IncidentService;

@ExtendWith(MockitoExtension.class)
class IncidentServiceTest {

    @Mock
    private IncidentReportRepository repository;

    @InjectMocks
    private IncidentService service;

    @Test
    void report_startsAsOpenAndTrimsText() {
        when(repository.save(any(IncidentReport.class))).thenAnswer(inv -> inv.getArgument(0));

        IncidentResponse result = service.report("emp-001",
                new CreateIncidentRequest("  Broken light  ", " Level 2 corridor ", Severity.LOW));

        assertThat(result.status()).isEqualTo(IncidentStatus.OPEN);
        assertThat(result.title()).isEqualTo("Broken light");
        assertThat(result.description()).isEqualTo("Level 2 corridor");
    }

    @Test
    void updateStatus_changesStatus() {
        IncidentReport report = new IncidentReport("emp-001", "t", "d", Severity.HIGH);
        when(repository.findById(1L)).thenReturn(Optional.of(report));

        IncidentResponse result = service.updateStatus(1L, IncidentStatus.IN_REVIEW);

        assertThat(result.status()).isEqualTo(IncidentStatus.IN_REVIEW);
    }

    @Test
    void updateStatus_throwsWhenNotFound() {
        when(repository.findById(99L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> service.updateStatus(99L, IncidentStatus.RESOLVED))
                .isInstanceOf(ResourceNotFoundException.class);
    }

    @Test
    void updateStatus_cannotReopenResolved() {
        IncidentReport report = new IncidentReport("emp-001", "t", "d", Severity.LOW);
        report.changeStatus(IncidentStatus.RESOLVED);
        when(repository.findById(1L)).thenReturn(Optional.of(report));

        assertThatThrownBy(() -> service.updateStatus(1L, IncidentStatus.OPEN))
                .isInstanceOf(BusinessRuleException.class);
    }
}
