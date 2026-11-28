# Internship Defence Management System (IDMS)

A database-driven system that digitises the internship lifecycle at a university: registration, supervisor assignment, daily attendance, report submission, defence scheduling, evaluation and final grade.

> **Team project** (4 members), built for the *Advanced Database Management System* course at AIUB.

## The problem
Internship tracking usually lives in spreadsheets, email chains and paper forms. Information gets lost and students wait too long for approvals and results. IDMS keeps students, faculty, company supervisors and admins in one structured system.

## Who uses it
| Role | What they do |
|------|--------------|
| Student | Register for an internship, upload the appointment letter, view attendance, submit the report, see defence schedule and final grade |
| Admin | Review and approve registrations, assign a faculty supervisor |
| Faculty supervisor | View assigned students, schedule defences, evaluate, assign the final grade |
| Company supervisor | Verify daily attendance of assigned students |

## Database design
Ten tables, normalised to 3NF:
`Student`, `FacultySupervisor`, `CompanySupervisor`, `Company`, `Admin`, `InternshipRegistration`, `InternshipReport`, `AttendanceRecord`, `InternshipDefence`, `Evaluation`.

| Diagram | File |
|---------|------|
| ER diagram | [docs/er-diagram.png](docs/er-diagram.png) |
| Relational schema | [docs/relational-schema.png](docs/relational-schema.png) |
| Class diagram | [docs/class-diagram.png](docs/class-diagram.png) |
| Use-case diagram | [docs/use-case-diagram.png](docs/use-case-diagram.png) |
| Activity diagram | [docs/activity-diagram.png](docs/activity-diagram.png) |

## UI planning
Mock-ups for the login page and the student, company supervisor and admin dashboards are in [`docs/`](docs/) (`ui-*.png`).

## SQL and PL/SQL
The report also covers: loops, conditional statements, subqueries, joins, explicit cursors, row-level and statement-level triggers, stored functions and procedures, and packages.

## How to run
1. Install Oracle Database (Express Edition works) and open SQL Developer or APEX SQL Scripts.
2. Run [`sql/01_schema.sql`](sql/01_schema.sql) to create the sequences and tables.
3. Insert sample data and run the PL/SQL scripts.

## Tech
Oracle SQL, PL/SQL

## My contribution
Scenario description, class diagram, table creation in SQL, and basic PL/SQL.
