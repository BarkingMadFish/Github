# Marine PMS project

The user is building a database for a Marine PMS (Planned Maintenance System for ships)
and is learning SQL at the same time. They are a beginner with SQL and git.

## How to work with the user
- Explain in simple English, step by step. English is not their first language.
- Teach, don't just do: show the SQL, explain why, and give small exercises.
- When they send exercise answers, check them and explain mistakes kindly.
- Give terminal commands one per code block (pasting several lines has caused problems).

## Setup
- Database: SQLite (`/usr/bin/sqlite3`). Plan to move to PostgreSQL later.
- Project folder: `marine-pms-db/`
  - `01_schema.sql`: tables
  - `02_seed.sql`: sample data
  - `03_practice_queries.sql`: lessons and exercises
  - `build_db.sh`: rebuilds `pms.db` from the SQL files
- `pms.db` is in `.gitignore`. All changes to structure or data go into the `.sql` files.
- VS Code extensions: SQLite Viewer (table view), SQLTools + SQLite driver (run SQL).
  SQLTools uses Node from Homebrew: `/opt/homebrew/bin/node` (set in `.vscode/settings.json`).

## Two Macs (Mac Studio and MacBook)
- Synced through GitHub: `github.com/BarkingMadFish/Github`.
- Start work: `git pull`, then `./marine-pms-db/build_db.sh`
- Finish work: `git add .`, `git commit -m "..."`, `git push`
- The MacBook also needs `brew install node` for SQLTools.

## Database design
`vessel -> equipment -> job -> work_order`, plus `running_hours`, `spare_part`,
`spare_stock` and `job_spare`.
- `equipment.parent_id` makes a tree (Main Engine -> Turbocharger). `code` holds the SFI code.
- `job.interval_type` is `DAYS` (calendar) or `HOURS` (running hours).
- Dates are stored as text: `YYYY-MM-DD`.

## Learning progress
- [x] Lesson set 1 created (SELECT, WHERE, JOIN, GROUP BY, PMS queries)
- [ ] Exercises A–D in `03_practice_queries.sql`
- [ ] Puzzle: the fuel pump job has no hour counter of its own (it uses Main Engine hours). Solve it with `parent_id`.
- Next topics: INSERT/UPDATE/DELETE, transactions, normalization, views, indexes, then PostgreSQL.

Update this section as the user progresses.
