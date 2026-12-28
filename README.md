# School Information System Operations Lab

A hands-on Microsoft Access practice project focused on school-style data operations: student records, class assignments, attendance, data quality checks, and reporting.

> **Portfolio disclosure:** This is an independent learning project created for skills practice. It is not affiliated with Burnaby School District or any school district, and it is not a production student information system. All names, IDs, phone numbers, email addresses, and records in the sample dataset are fictional.

## Project goals

- Import and structure CSV data in Microsoft Access.
- Work with tables, primary keys, relationships, queries, forms, and reports.
- Identify duplicate IDs and incomplete parent-contact fields without silently changing source data.
- Update a record only when a change is explicitly authorized.
- Produce a date-specific attendance report.
- Document the steps and evidence clearly.

## Scenario

You are supporting a fictional K–6 school office. You receive three data extracts:

| File | Purpose | Records |
|---|---|---:|
| `data/raw/Students.csv` | Student and parent-contact records | 30 |
| `data/raw/Classes.csv` | Class and teacher reference data | 6 |
| `data/raw/Attendance.csv` | Daily attendance for 14 December 2026 | 30 |

The sample deliberately contains data-quality exceptions, including a duplicate Student ID and missing contact fields. The correct response is to identify and document exceptions, not to guess missing values or delete records.

## Suggested database model

```mermaid
erDiagram
    CLASSES ||--o{ STUDENTS : contains
    STUDENTS ||--o{ ATTENDANCE : has
    CLASSES {
      string ClassID PK
      string ClassName
      int Grade
      string TeacherName
      string Room
    }
    STUDENTS {
      string RecordKey PK
      string StudentID
      string FirstName
      string LastName
      int Grade
      string ClassID FK
      string EnrollmentStatus
      date EnrollmentDate
      string ParentName
      string ParentPhone
      string ParentEmail
    }
    ATTENDANCE {
      string AttendanceID PK
      string RecordKey FK
      date AttendanceDate
      string AttendanceStatus
      string Notes
    }
```

`RecordKey` is the stable unique key for the sample student row. `StudentID` is intentionally not unique in the raw file so that a duplicate-ID check can be practised.

## Repository map

```text
school-information-system-operations-lab/
├── access/
│   └── queries/          # Access SQL examples for practice tasks
├── data/
│   └── raw/              # Fictional source CSVs
├── docs/                 # Setup, data dictionary, assessment and QA rules
├── evidence/
│   └── screenshots/      # Add your own redacted practice screenshots
├── .gitignore
└── README.md
```

## Getting started

1. Use Microsoft Access desktop (Windows) and create a blank database named `SISO_Practice.accdb`.
2. Follow [`docs/access-setup.md`](docs/access-setup.md) to import the CSV files and configure keys.
3. Review the [`docs/data-dictionary.md`](docs/data-dictionary.md).
4. Attempt the exercises in [`docs/practical-assessment.md`](docs/practical-assessment.md) before looking at the query examples.
5. Use [`access/queries/`](access/queries/) to compare your query design after attempting each task.
6. Record what you learned in [`docs/learning-log-template.md`](docs/learning-log-template.md).

## Data protection and safe handling

- Use only the fictional sample data in this repository.
- Do not upload real student, parent, colleague, or employer information.
- Do not commit your local `.accdb` / `.laccdb` database file. The database is generated locally from the CSVs.
- Before publishing screenshots, verify that they contain only fictional sample records and no personal account details.
- Do not describe this project as professional SIS administration or production school-system experience. Describe it as a self-directed Access practice project.

## Tools

- Microsoft Access desktop
- CSV files included in this repository
- Git / GitHub for version control and portfolio presentation

## Portfolio description

**School Information System Operations Lab** — Built a fictional school-data practice database in Microsoft Access, importing student, class, and attendance records; designing relational tables and queries; identifying duplicate identifiers and missing contact fields; and generating attendance reports while documenting data-quality controls.
