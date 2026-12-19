package com.fermion.wellness.incident.repository;

import java.util.List;

import org.springframework.data.jpa.repository.JpaRepository;

import com.fermion.wellness.incident.entity.IncidentReport;
import com.fermion.wellness.incident.entity.IncidentStatus;

public interface IncidentReportRepository extends JpaRepository<IncidentReport, Long> {

    List<IncidentReport> findByEmployeeIdOrderByCreatedAtDesc(String employeeId);

    List<IncidentReport> findAllByOrderByCreatedAtDesc();

    List<IncidentReport> findByStatusOrderByCreatedAtDesc(IncidentStatus status);
}
