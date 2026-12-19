package com.fermion.wellness.incident.service;

import java.util.List;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.fermion.wellness.common.exception.BusinessRuleException;
import com.fermion.wellness.common.exception.ResourceNotFoundException;
import com.fermion.wellness.incident.dto.CreateIncidentRequest;
import com.fermion.wellness.incident.dto.IncidentResponse;
import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;
import com.fermion.wellness.incident.repository.IncidentReportRepository;

@Service
public class IncidentService {

    private final IncidentReportRepository repository;

    public IncidentService(IncidentReportRepository repository) {
        this.repository = repository;
    }

    @Transactional
    public IncidentResponse report(String employeeId, CreateIncidentRequest request) {
        IncidentReport saved = repository.save(new IncidentReport(
                employeeId, request.title().trim(), request.description().trim(), request.severity()));
        return IncidentResponse.from(saved);
    }

    @Transactional(readOnly = true)
    public List<IncidentResponse> myReports(String employeeId) {
        return repository.findByEmployeeIdOrderByCreatedAtDesc(employeeId).stream()
                .map(IncidentResponse::from)
                .toList();
    }

    /** Admin list. {@code status} is optional: null means "all". */
    @Transactional(readOnly = true)
    public List<IncidentResponse> allReports(IncidentStatus status) {
        List<IncidentReport> rows = (status == null)
                ? repository.findAllByOrderByCreatedAtDesc()
                : repository.findByStatusOrderByCreatedAtDesc(status);
        return rows.stream().map(IncidentResponse::from).toList();
    }

    /**
     * Rule: a RESOLVED report is closed and cannot be re-opened.
     * No explicit save() needed: the entity is "managed" inside the transaction,
     * so JPA flushes the change automatically on commit (dirty checking).
     */
    @Transactional
    public IncidentResponse updateStatus(Long id, IncidentStatus newStatus) {
        IncidentReport report = repository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Incident report", id));
        if (report.getStatus() == IncidentStatus.RESOLVED && newStatus != IncidentStatus.RESOLVED) {
            throw new BusinessRuleException("A resolved incident cannot be re-opened");
        }
        report.changeStatus(newStatus);
        return IncidentResponse.from(report);
    }
}
