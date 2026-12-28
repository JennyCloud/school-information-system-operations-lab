-- Task 1: Active Grade 5 students
SELECT StudentID, FirstName, LastName, Grade, ClassID, EnrollmentStatus
FROM Students
WHERE Grade = 5
  AND EnrollmentStatus = "Active"
ORDER BY LastName, FirstName;
