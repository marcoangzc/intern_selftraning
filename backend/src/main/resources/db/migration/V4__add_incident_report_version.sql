-- Flyway migration V4: optimistic locking for incident reports (see @Version in IncidentReport.java).
-- Every UPDATE adds 1; an UPDATE based on an old version matches no row and is rejected.
ALTER TABLE incident_report ADD COLUMN version BIGINT DEFAULT 0 NOT NULL;
