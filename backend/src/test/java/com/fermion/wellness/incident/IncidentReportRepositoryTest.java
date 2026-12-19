package com.fermion.wellness.incident;

import static org.assertj.core.api.Assertions.assertThat;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;

import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.entity.Severity;
import com.fermion.wellness.incident.repository.IncidentReportRepository;

/**
 * Repository slice test against a real (H2) database. Flyway runs first, so the
 * 3 seed rows from V3 are present.
 */
@DataJpaTest
class IncidentReportRepositoryTest {

    @Autowired
    private IncidentReportRepository repository;

    @Test
    void findByStatus_returnsOnlyMatchingRows() {
        repository.save(new IncidentReport("emp-009", "New one", "desc", Severity.LOW));

        List<IncidentReport> open = repository.findByStatusOrderByCreatedAtDesc(IncidentStatus.OPEN);

        assertThat(open).extracting(IncidentReport::getStatus).containsOnly(IncidentStatus.OPEN);
        assertThat(open).extracting(IncidentReport::getEmployeeId).contains("emp-009");
    }
}
