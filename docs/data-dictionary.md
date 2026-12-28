# Data Dictionary

All data is fictional and intended only for learning.

## Classes

| Field | Type | Description |
|---|---|---|
| ClassID | Short Text (PK) | Unique class key |
| ClassName | Short Text | Human-readable class name |
| Grade | Number | Grade level |
| TeacherName | Short Text | Fictional teacher name |
| Room | Short Text | Room number stored as text or number |

## Students

| Field | Type | Description |
|---|---|---|
| RecordKey | Short Text (PK) | Unique row key used to relate attendance |
| StudentID | Short Text | Student identifier; intentionally contains a duplicate in the source file |
| FirstName | Short Text | Fictional first name |
| LastName | Short Text | Fictional last name |
| Grade | Number | Grade level |
| ClassID | Short Text (FK) | References `Classes.ClassID` |
| EnrollmentStatus | Short Text | Example values: Active, Pending, Inactive |
| EnrollmentDate | Date/Time | Enrolment date |
| ParentName | Short Text | Fictional parent/guardian name |
| ParentPhone | Short Text | Fictional phone number; may be blank |
| ParentEmail | Short Text | Fictional email; may be blank |

## Attendance

| Field | Type | Description |
|---|---|---|
| AttendanceID | Short Text (PK) | Unique attendance-row key |
| RecordKey | Short Text (FK) | References `Students.RecordKey` |
| AttendanceDate | Date/Time | Attendance date |
| AttendanceStatus | Short Text | Example values: Present, Absent, Late |
| Notes | Short Text / Long Text | Optional note |

## Key design notes

- Use `RecordKey` as the Students primary key because it uniquely identifies each row in the supplied file.
- Keep `StudentID` as a normal indexed/non-indexed text field for the duplicate detection exercise; do not enforce uniqueness on it for this dataset.
- Use `AttendanceID` as the Attendance primary key.
- Use `ClassID` as the Classes primary key.
- Use Short Text for identifiers and telephone numbers. They are labels, not quantities to calculate.
