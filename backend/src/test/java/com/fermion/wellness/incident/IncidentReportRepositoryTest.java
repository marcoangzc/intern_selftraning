package com.fermion.wellness.incident;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import java.util.List;

import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.dao.OptimisticLockingFailureException;

import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.entity.Severity;
import com.fermion.wellness.incident.repository.IncidentReportRepository;

import jakarta.persistence.EntityManager;

/**
 * Repository slice test against a real (H2) database. Flyway runs first, so the
 * 3 seed rows from V3 are present.
 */
@DataJpaTest
class IncidentReportRepositoryTest {

    @Autowired
    private IncidentReportRepository repository;

    @Autowired
    private EntityManager entityManager;

    @Test
    void findByStatus_returnsOnlyMatchingRows() {
        repository.save(new IncidentReport("emp-009", "New one", "desc", Severity.LOW));

        List<IncidentReport> open = repository.findByStatusOrderByCreatedAtDesc(IncidentStatus.OPEN);

        assertThat(open).extracting(IncidentReport::getStatus).containsOnly(IncidentStatus.OPEN);
        assertThat(open).extracting(IncidentReport::getEmployeeId).contains("emp-009");
    }

    /** Two admins load the same row; the slower one must not overwrite the faster one. */
    @Test
    void save_rejectsUpdateBasedOnAnOldVersion() {
        Long id = repository.saveAndFlush(new IncidentReport("emp-009", "t", "d", Severity.LOW)).getId();
        entityManager.clear();
        IncidentReport adminA = repository.findById(id).orElseThrow();
        entityManager.detach(adminA);
        IncidentReport adminB = repository.findById(id).orElseThrow();
        entityManager.detach(adminB);

        adminA.changeStatus(IncidentStatus.RESOLVED);
        repository.saveAndFlush(adminA);

        adminB.changeStatus(IncidentStatus.IN_REVIEW);
        assertThatThrownBy(() -> repository.saveAndFlush(adminB))
                .isInstanceOf(OptimisticLockingFailureException.class);
    }
}
