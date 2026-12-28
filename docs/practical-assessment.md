# Practical Assessment: Student Records and Attendance

**Practice time target:** 35 minutes after the database is imported. This is a self-designed practice exercise, not an official school-district test or published test outline.

## Scenario

You are helping a fictional school office prepare student and attendance information. Complete each task in Microsoft Access. Prioritize accuracy and traceability. Do not invent missing information or delete records just to make the data look clean.

## Task 1 — Student Search

Find all students in Grade 5 whose `EnrollmentStatus` is `Active`.

Display: `StudentID`, `FirstName`, `LastName`, `Grade`, `ClassID`, and `EnrollmentStatus`.

Sort by last name, then first name.

## Task 2 — Duplicate Student IDs

Identify any `StudentID` values that occur more than once. Show the duplicated ID and the number of records for that ID. Do not delete or merge records.

## Task 3 — Missing Parent Contact Information

Identify student records where `ParentPhone` OR `ParentEmail` is blank. Include `RecordKey`, `StudentID`, student name, parent name, phone, and email. Treat a blank field as an exception to be reviewed; do not guess a value.

## Task 4 — Authorized Record Update

The school has confirmed that the record with `StudentID` `S1022` should change from `Pending` to `Active`.

Locate the correct record, verify the current value, update only that record, and verify the saved value. Use the unique `RecordKey` to target the correct row once located.

## Task 5 — Attendance Report

Create a report for **14 December 2026** showing `StudentID`, student name, `AttendanceDate`, and `AttendanceStatus`. Sort or group by attendance status, then by student name.

## Submission evidence

Save redacted screenshots showing:

1. Task 1 query design and result.
2. Task 2 duplicate-ID query result.
3. Task 3 missing-contact query result.
4. Task 4 updated record and verification.
5. Task 5 report preview.

Screenshots should contain only the fictional sample data. Do not include private accounts, real student information, or employer information.

## Self-review checklist

- [ ] Imported all three files without losing leading zeros or field values.
- [ ] Used the correct primary keys.
- [ ] Created and checked table relationships.
- [ ] Used criteria correctly in queries.
- [ ] Identified exceptions without silently modifying source data.
- [ ] Updated only the authorized record.
- [ ] Produced a readable attendance report.
