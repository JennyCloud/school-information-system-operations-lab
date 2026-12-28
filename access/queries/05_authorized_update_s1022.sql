-- Task 4: Run only after verifying the correct row and the authorized change.
-- RecordKey is used to target one unique row rather than relying on StudentID.
UPDATE Students
SET EnrollmentStatus = "Active"
WHERE RecordKey = "STU-022"
  AND StudentID = "S1022"
  AND EnrollmentStatus = "Pending";

-- After running the update, verify the saved row with:
-- SELECT RecordKey, StudentID, FirstName, LastName, EnrollmentStatus
-- FROM Students WHERE RecordKey = "STU-022";
