-- Task 3: Records missing either phone or email
SELECT RecordKey, StudentID, FirstName, LastName,
       ParentName, ParentPhone, ParentEmail
FROM Students
WHERE Nz(Trim([ParentPhone]), "") = ""
   OR Nz(Trim([ParentEmail]), "") = ""
ORDER BY LastName, FirstName;
