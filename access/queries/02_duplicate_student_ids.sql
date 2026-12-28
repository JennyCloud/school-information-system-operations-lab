-- Task 2: Student IDs that occur more than once
SELECT StudentID, Count(*) AS RecordCount
FROM Students
GROUP BY StudentID
HAVING Count(*) > 1
ORDER BY StudentID;
