WITH RECURSIVE chains AS (
    -- Start from the top-level employee who has no manager
    SELECT
        "EmployeeID" AS first,
        "EmployeeID" AS last,
        "EmployeeID"::text AS chain
    FROM employee
    WHERE "ManagerID" IS NULL

    UNION ALL

    -- Add direct subordinates to the current chain
    SELECT
        c.first,
        e."EmployeeID" AS last,
        c.chain || ' -> ' || e."EmployeeID"::text AS chain
    FROM chains c
    JOIN employee e
        ON e."ManagerID" = c.last
)
SELECT *
FROM chains
WHERE last NOT IN (
    SELECT "ManagerID"
    FROM employee
    WHERE "ManagerID" IS NOT NULL
);