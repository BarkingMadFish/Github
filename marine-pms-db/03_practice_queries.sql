-- Practice queries, from easy to harder.
-- Open the database:  sqlite3 pms.db
-- Then paste one query at a time. Try to write it yourself first!

-- ===== Lesson 1: SELECT and WHERE =====

-- 1.1 All vessels
SELECT * FROM vessel;

-- 1.2 Only critical equipment
SELECT code, name, maker FROM equipment WHERE is_critical = 1;

-- 1.3 Jobs based on running hours, biggest interval first
SELECT title, interval_value FROM job
WHERE interval_type = 'HOURS'
ORDER BY interval_value DESC;


-- ===== Lesson 2: JOIN (combine tables) =====

-- 2.1 Each piece of equipment with its vessel name
SELECT v.name AS vessel, e.code, e.name AS equipment
FROM equipment e
JOIN vessel v ON v.vessel_id = e.vessel_id
ORDER BY v.name, e.code;

-- 2.2 Equipment tree: child and its parent
SELECT child.name AS component, parent.name AS belongs_to
FROM equipment child
LEFT JOIN equipment parent ON parent.equipment_id = child.parent_id;


-- ===== Lesson 3: GROUP BY (counting) =====

-- 3.1 How many jobs per vessel
SELECT v.name, COUNT(j.job_id) AS jobs
FROM vessel v
LEFT JOIN equipment e ON e.vessel_id = v.vessel_id
LEFT JOIN job j       ON j.equipment_id = e.equipment_id
GROUP BY v.name;


-- ===== Lesson 4: Real PMS questions =====

-- 4.1 Spare parts below minimum stock (need to order)
SELECT v.name AS vessel, p.name AS part, s.quantity, s.min_qty
FROM spare_stock s
JOIN vessel v     ON v.vessel_id = s.vessel_id
JOIN spare_part p ON p.part_id = s.part_id
WHERE s.quantity < s.min_qty;

-- 4.2 Calendar jobs: next due date
SELECT title, last_done_date,
       date(last_done_date, '+' || interval_value || ' days') AS next_due
FROM job
WHERE interval_type = 'DAYS';

-- 4.3 Running-hour jobs: hours left until due (negative = OVERDUE)
SELECT j.title,
       j.last_done_hours + j.interval_value AS due_at_hours,
       rh.hours AS current_hours,
       (j.last_done_hours + j.interval_value) - rh.hours AS hours_left
FROM job j
JOIN running_hours rh ON rh.equipment_id = j.equipment_id
WHERE j.interval_type = 'HOURS'
  AND rh.reading_date = (SELECT MAX(reading_date) FROM running_hours
                         WHERE equipment_id = j.equipment_id)
ORDER BY hours_left;

-- ===== Your exercises (write these yourself) =====
-- A. List all work orders with status 'DONE', show job title and who did it.
-- B. Show which spare parts are needed for each job on MV Ocean Star.
-- C. Find jobs on critical equipment that have NO work order yet.
-- D. Running hours of the Main Engine in November 2026 (difference between readings).
