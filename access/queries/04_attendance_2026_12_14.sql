-- Task 5: Attendance report source query for 14 December 2026
SELECT Students.StudentID,
       Students.FirstName,
       Students.LastName,
       Attendance.AttendanceDate,
       Attendance.AttendanceStatus
FROM Students
INNER JOIN Attendance
    ON Students.RecordKey = Attendance.RecordKey
WHERE Attendance.AttendanceDate = DateSerial(2026, 12, 14)
ORDER BY Attendance.AttendanceStatus,
         Students.LastName,
         Students.FirstName;
