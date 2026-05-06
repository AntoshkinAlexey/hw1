SELECT
    d."Name",
    d."DepartmentID",
    COUNT(e."EmployeeID") AS "EmployedNumber"
FROM department d
LEFT JOIN employeedepartmenthistory e
    ON d."DepartmentID" = e."DepartmentID"
   AND e."StartDate"::date <= DATE '1999-05-01'
   AND (
       e."EndDate" IS NULL
       OR e."EndDate"::date >= DATE '1999-05-01'
   )
GROUP BY d."DepartmentID", d."Name"
ORDER BY "EmployedNumber" DESC;