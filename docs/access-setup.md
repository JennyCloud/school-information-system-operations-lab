# Microsoft Access Setup Guide

## Before you begin

Create a working folder on your computer. Keep the three CSV files together. This project uses fictional records only.

## 1. Create the database

1. Open **Microsoft Access**.
2. Select **Blank database**.
3. Enter `SISO_Practice.accdb` as the file name.
4. Choose a location you can find easily, then select **Create**.
5. If Access opens a blank table, close it without saving; you will import the supplied CSV files instead.

## 2. Import the reference table: Classes.csv

1. Go to **External Data**.
2. Choose **New Data Source → From File → Text File** (the exact ribbon wording may vary slightly by Access version).
3. Browse to `data/raw/Classes.csv`.
4. Select **Import the source data into a new table in the current database**.
5. Choose **Delimited** and select **Comma**. Confirm that **First Row Contains Field Names** is checked.
6. Keep the field names as supplied.
7. Set `ClassID` to **Short Text** and choose `ClassID` as the primary key when prompted.
8. Name the table `Classes` and finish the import.

## 3. Import Students.csv

Repeat the import process for `data/raw/Students.csv`.

Recommended field types:

| Field | Access data type |
|---|---|
| RecordKey | Short Text |
| StudentID | Short Text |
| FirstName, LastName | Short Text |
| Grade | Number (Integer) |
| ClassID | Short Text |
| EnrollmentStatus | Short Text |
| EnrollmentDate | Date/Time |
| ParentName, ParentPhone, ParentEmail | Short Text |

Choose `RecordKey` as the primary key. **Do not choose StudentID as the primary key** because this sample intentionally includes a duplicate StudentID for the data-quality exercise. Keep phone numbers as text so leading zeros, punctuation, and formatting are preserved.

## 4. Import Attendance.csv

Repeat the process for `data/raw/Attendance.csv`.

Recommended field types:

| Field | Access data type |
|---|---|
| AttendanceID | Short Text |
| RecordKey | Short Text |
| AttendanceDate | Date/Time |
| AttendanceStatus | Short Text |
| Notes | Short Text (or Long Text) |

Choose `AttendanceID` as the primary key.

## 5. Create relationships

1. Select **Database Tools → Relationships**.
2. Add `Classes`, `Students`, and `Attendance`.
3. Drag `Classes.ClassID` to `Students.ClassID`.
4. Drag `Students.RecordKey` to `Attendance.RecordKey`.
5. Select **Enforce Referential Integrity** for each relationship if Access accepts the relationship without errors.
6. Save the relationship layout.

Expected model:

- One class can contain many student records.
- One student record can have many attendance records.

If Access reports an integrity error, stop and inspect the field types and source values rather than forcing the relationship.

## 6. Save and verify

Confirm that the Navigation Pane contains three tables: `Classes`, `Students`, and `Attendance`. Open each table and verify that the rows and headers imported correctly. Do not edit the raw CSV files to hide the intentional data-quality issues.

## Important note about the Access file

The `.accdb` file is created locally on your computer and is intentionally excluded from Git. Publish the source CSVs, documentation, query examples, and redacted screenshots—not your live database file.
