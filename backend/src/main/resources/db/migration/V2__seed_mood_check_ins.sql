-- Demo data so the history list and charts are not empty on first run.
INSERT INTO mood_check_in (employee_id, mood, note, check_in_date, created_at) VALUES
    ('emp-001', 4, 'Good sleep',      CURRENT_DATE - INTERVAL '1' DAY, CURRENT_TIMESTAMP),
    ('emp-001', 3, NULL,              CURRENT_DATE - INTERVAL '2' DAY, CURRENT_TIMESTAMP),
    ('emp-001', 2, 'Deadline stress', CURRENT_DATE - INTERVAL '3' DAY, CURRENT_TIMESTAMP),
    ('emp-001', 4, NULL,              CURRENT_DATE - INTERVAL '4' DAY, CURRENT_TIMESTAMP),
    ('emp-001', 5, 'Team lunch',      CURRENT_DATE - INTERVAL '5' DAY, CURRENT_TIMESTAMP),
    ('emp-002', 3, NULL,              CURRENT_DATE - INTERVAL '1' DAY, CURRENT_TIMESTAMP),
    ('emp-002', 4, NULL,              CURRENT_DATE - INTERVAL '2' DAY, CURRENT_TIMESTAMP),
    ('emp-002', 1, 'Sick',            CURRENT_DATE - INTERVAL '3' DAY, CURRENT_TIMESTAMP);
