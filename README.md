# EXAMORA — Smart Exam Hall Seating Planner (Pure C99 Terminal Edition)

100% Pure C99 implementation (`gcc -std=c99`) built to run natively in the **VS Code Integrated Terminal** (and Windows Command Prompt / PowerShell / Linux / macOS) with zero JavaScript, TypeScript, Python, or external database dependencies.

## Quick Build & Run in VS Code Terminal

Open the `examora_c_terminal` folder in VS Code, open the terminal (`Ctrl + ~`), and run:

### 1. Build & Run Main Application (Full Admin + Staff + Student Suite)
```powershell
gcc -Wall -Wextra -Werror -std=c99 -O2 -Isrc src/*.c -o examora.exe
.\examora.exe
```

### 2. Build & Run Standalone Student Self-Service Portal
```powershell
gcc -Wall -Wextra -Werror -std=c99 -O2 -Isrc student_portal/student_portal.c src/seating_engine.c src/ui.c src/storage.c src/seed.c src/student.c src/course.c src/hall.c src/exam.c src/allocation.c src/chart.c src/verification.c src/reports.c src/settings.c -o student_portal.exe
.\student_portal.exe
```

### 3. Build & Run Automated C99 Unit & Integration Tests
```powershell
gcc -Wall -Wextra -Werror -std=c99 -O2 -Isrc src/seating_engine.c tests/seating_engine_test.c -o seating_engine_test.exe
.\seating_engine_test.exe

gcc -Wall -Wextra -Werror -std=c99 -O2 -Isrc tests/app_integration_test.c src/seating_engine.c src/ui.c src/storage.c src/seed.c src/student.c src/course.c src/hall.c src/exam.c src/allocation.c src/chart.c src/verification.c src/reports.c src/settings.c -o app_integration_test.exe
.\app_integration_test.exe
```

Or with GNU Make (`mingw32-make`):
```powershell
mingw32-make
mingw32-make test
```

## Features Included (100% Pure C99)

- **Command Dashboard**: 7 live KPI cards, C Block & ALML compliance summary, Wrong-Seat Monitoring alert feed, ANSI TrueColor Course & Hall Occupancy bar charts, and Recent Activity log.
- **Core C99 Seating Allocation Engine (`src/seating_engine.c`)**: Multi-strategy deterministic solver with swap repair, same-course orthogonal & optional 8-way diagonal adjacency prevention, pre-allocation sorting, dynamic courses (CSE, CSE-CS, ALML, ECE, EEE, MECH, CIVIL + custom courses), and honest capacity/impossibility diagnostics.
- **Staff Seat Verification & Wrong-Seat Detection (`src/verification.c`)**: Roll lookup, official C Block seat card, interactive mini seat map, live mismatch preview, `VERIFIED` / `WRONG SEAT` / `REQUIRES REVIEW` classification, Unverified Students queue, and Hall Occupancy monitor.
- **Wrong-Seat Records & Correction Audit Log (`src/verification.c`)**: Filterable audit history + non-destructive resolution (`RETURNED`, `REASSIGN`, `ESCALATE`) preserving original incident records and writing follow-up `VERIFIED` entries + CSV export.
- **Interactive Seating Chart Matrix (`src/chart.c`)**: Visual color-coded C Block hall matrix with 3 zoom levels, course filter (e.g. highlight `ALML`), roll/name search highlights, red wrong-seat/conflict indicators, and seat details inspector.
- **Student Management & Separate Student Files (`src/student.c`, `student_files/`)**: Paginated 300+ student registry, search/filter/sort, CRUD, idempotent 200-student batch loader, CSV bulk import/export, separate per-branch CSV files (`student_files/`), and individual Student Admit Card / Hall Ticket `.txt` export (`exports/hall_tickets/`).
- **Courses, C Block Halls & Examinations (`src/course.c`, `src/hall.c`, `src/exam.c`)**: Complete CRUD with C Block standardization policy and enrollment deletion guards.
- **Reports & Exports (`src/reports.c`)**: Complete Seating Arrangement, C Block Hall Charts, Student-wise List, Course-wise ALML Summary, Unallocated List, Wrong-Seat Incidents Report, and Hall Occupancy CSVs saved into `exports/`.
- **Admin Settings & Persistent File Storage (`src/settings.c`, `src/storage.c`)**: Automatic pure-C persistence across restarts in `data/` plus fresh demo reset and built-in C99 self-diagnostics.
