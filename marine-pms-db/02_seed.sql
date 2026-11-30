-- Sample data to practise with
-- Run: sqlite3 pms.db < 02_seed.sql

PRAGMA foreign_keys = ON;

INSERT INTO vessel (vessel_id, name, imo_number, vessel_type, flag, built_year) VALUES
    (1, 'MV Ocean Star', '9123456', 'Bulk carrier', 'Malta', 2012),
    (2, 'MT Blue Wave',  '9234567', 'Oil tanker',   'Liberia', 2016);

INSERT INTO equipment (equipment_id, vessel_id, parent_id, code, name, maker, model, is_critical, has_counter) VALUES
    (1, 1, NULL, '601',    'Main Engine',            'MAN B&W', '6S50MC-C', 1, 1),
    (2, 1, 1,    '601.01', 'ME Fuel Injection Pump', 'MAN B&W', NULL,       1, 0),
    (3, 1, 1,    '601.02', 'ME Turbocharger',        'ABB',     'TPL73',    1, 1),
    (4, 1, NULL, '602',    'Generator Engine No.1',  'Yanmar',  '6EY18',    1, 1),
    (5, 1, NULL, '721',    'Main Air Compressor',    'Sperre',  'HV2/200',  0, 1),
    (6, 2, NULL, '601',    'Main Engine',            'Wartsila','RT-flex50',1, 1);

INSERT INTO running_hours (equipment_id, reading_date, hours) VALUES
    (1, '2026-10-31', 41200),
    (1, '2026-11-30', 41850),
    (3, '2026-11-30', 18300),
    (4, '2026-11-30', 22150),
    (5, '2026-11-30', 6400),
    (6, '2026-11-30', 30120);

INSERT INTO job (job_id, equipment_id, title, interval_type, interval_value, responsible, last_done_date, last_done_hours) VALUES
    (1, 1, 'ME crankcase inspection',          'DAYS',  180,  'Chief Engineer', '2026-05-10', NULL),
    (2, 2, 'Overhaul fuel injection pump',     'HOURS', 8000, '2nd Engineer',   NULL,         34000),
    (3, 3, 'Turbocharger air filter cleaning', 'HOURS', 500,  '3rd Engineer',   NULL,         17900),
    (4, 4, 'GE No.1 lube oil change',          'HOURS', 1500, '3rd Engineer',   NULL,         20800),
    (5, 5, 'Air compressor valve overhaul',    'HOURS', 2000, '4th Engineer',   NULL,         5100),
    (6, 6, 'ME crankcase inspection',          'DAYS',  180,  'Chief Engineer', '2026-09-01', NULL);

INSERT INTO work_order (job_id, due_date, status, done_date, done_by, hours_at_done, remarks) VALUES
    (1, '2026-05-10', 'DONE', '2026-05-10', 'C/E Petrenko', 39100, 'No findings'),
    (3, NULL,         'DONE', '2026-11-02', '3/E Ivanov',   17900, 'Filter heavily fouled'),
    (4, NULL,         'OPEN', NULL,         NULL,           NULL,  NULL);

INSERT INTO spare_part (part_id, part_number, name, maker, unit) VALUES
    (1, 'Y-119-35501', 'Lube oil filter element', 'Yanmar',  'pcs'),
    (2, 'S-HV2-VLV',   'Compressor valve kit',    'Sperre',  'set'),
    (3, 'ABB-TPL-AF',  'Turbo air filter mat',    'ABB',     'pcs');

INSERT INTO spare_stock (vessel_id, part_id, quantity, min_qty, location) VALUES
    (1, 1, 6, 4, 'ER store A-2'),
    (1, 2, 0, 1, 'ER store B-1'),
    (1, 3, 2, 2, 'ER store A-5');

INSERT INTO job_spare (job_id, part_id, quantity) VALUES
    (4, 1, 2),
    (5, 2, 1),
    (3, 3, 1);
