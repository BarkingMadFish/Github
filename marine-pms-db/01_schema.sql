-- Marine PMS - database structure (SQLite)
-- Run: sqlite3 pms.db < 01_schema.sql

PRAGMA foreign_keys = ON;

-- Ships in the fleet
CREATE TABLE vessel (
    vessel_id   INTEGER PRIMARY KEY,
    name        TEXT NOT NULL,
    imo_number  TEXT NOT NULL UNIQUE,      -- 7-digit IMO number
    vessel_type TEXT,                       -- Bulk carrier, Tanker, ...
    flag        TEXT,
    built_year  INTEGER
);

-- Machinery and equipment on board.
-- parent_id builds a tree: Main Engine -> Fuel System -> Fuel Pump
CREATE TABLE equipment (
    equipment_id INTEGER PRIMARY KEY,
    vessel_id    INTEGER NOT NULL REFERENCES vessel(vessel_id),
    parent_id    INTEGER REFERENCES equipment(equipment_id),
    code         TEXT NOT NULL,             -- e.g. SFI code "601.01"
    name         TEXT NOT NULL,
    maker        TEXT,
    model        TEXT,
    serial_no    TEXT,
    is_critical  INTEGER NOT NULL DEFAULT 0 CHECK (is_critical IN (0, 1)),
    has_counter  INTEGER NOT NULL DEFAULT 0 CHECK (has_counter IN (0, 1)),  -- tracks running hours?
    UNIQUE (vessel_id, code)
);

-- Running hour readings entered by the crew
CREATE TABLE running_hours (
    reading_id   INTEGER PRIMARY KEY,
    equipment_id INTEGER NOT NULL REFERENCES equipment(equipment_id),
    reading_date TEXT NOT NULL,             -- 'YYYY-MM-DD'
    hours        INTEGER NOT NULL CHECK (hours >= 0)
);

-- Maintenance job definitions (what to do and how often)
CREATE TABLE job (
    job_id          INTEGER PRIMARY KEY,
    equipment_id    INTEGER NOT NULL REFERENCES equipment(equipment_id),
    title           TEXT NOT NULL,
    description     TEXT,
    interval_type   TEXT NOT NULL CHECK (interval_type IN ('DAYS', 'HOURS')),
    interval_value  INTEGER NOT NULL CHECK (interval_value > 0),
    responsible     TEXT,                   -- Chief Engineer, 2nd Engineer, ...
    last_done_date  TEXT,
    last_done_hours INTEGER
);

-- Each time a job is done (or planned) = one work order
CREATE TABLE work_order (
    work_order_id INTEGER PRIMARY KEY,
    job_id        INTEGER NOT NULL REFERENCES job(job_id),
    due_date      TEXT,
    status        TEXT NOT NULL DEFAULT 'OPEN'
                  CHECK (status IN ('OPEN', 'DONE', 'POSTPONED', 'CANCELLED')),
    done_date     TEXT,
    done_by       TEXT,
    hours_at_done INTEGER,
    remarks       TEXT
);

-- Spare parts catalogue
CREATE TABLE spare_part (
    part_id      INTEGER PRIMARY KEY,
    part_number  TEXT NOT NULL,
    name         TEXT NOT NULL,
    maker        TEXT,
    unit         TEXT NOT NULL DEFAULT 'pcs',
    UNIQUE (maker, part_number)
);

-- Stock of each part on each vessel
CREATE TABLE spare_stock (
    vessel_id   INTEGER NOT NULL REFERENCES vessel(vessel_id),
    part_id     INTEGER NOT NULL REFERENCES spare_part(part_id),
    quantity    INTEGER NOT NULL DEFAULT 0 CHECK (quantity >= 0),
    min_qty     INTEGER NOT NULL DEFAULT 0,  -- reorder when below this
    location    TEXT,                         -- store room / shelf
    PRIMARY KEY (vessel_id, part_id)
);

-- Parts needed for a job (many-to-many)
CREATE TABLE job_spare (
    job_id   INTEGER NOT NULL REFERENCES job(job_id),
    part_id  INTEGER NOT NULL REFERENCES spare_part(part_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    PRIMARY KEY (job_id, part_id)
);
