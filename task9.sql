WITH latest_pay AS (
    SELECT DISTINCT ON ("EmployeeID")
        "EmployeeID",
        "Rate",
        "RateChangeDate"
    FROM employeepayhistory
    ORDER BY "EmployeeID", "RateChangeDate" DESC
),
base AS (
    SELECT
        e."EmployeeID",
        EXTRACT(YEAR FROM AGE(lp."RateChangeDate", e."BirthDate")) AS "Age",
        CASE WHEN e."Gender" = 'F' THEN 1 ELSE 0 END AS "IsFemale",
        CASE WHEN e."MaritalStatus" = 'S' THEN 1 ELSE 0 END AS "IsSingle",
        lp."Rate"
    FROM employee e
    JOIN latest_pay lp
        ON lp."EmployeeID" = e."EmployeeID"
),
results AS (
    SELECT
        1 AS sort_order,
        'Age' AS "Factor",
        'Age in years' AS "Encoding",
        COUNT(*) AS "EmployeeCount",
        ROUND(CORR("Age"::double precision, "Rate")::numeric, 4) AS "CorrelationWithRate"
    FROM base

    UNION ALL

    SELECT
        2,
        'Gender',
        'Female = 1, Male = 0',
        COUNT(*),
        ROUND(CORR("IsFemale"::double precision, "Rate")::numeric, 4)
    FROM base

    UNION ALL

    SELECT
        3,
        'MaritalStatus',
        'Single = 1, Married = 0',
        COUNT(*),
        ROUND(CORR("IsSingle"::double precision, "Rate")::numeric, 4)
    FROM base
)
SELECT
    "Factor",
    "Encoding",
    "EmployeeCount",
    "CorrelationWithRate"
FROM results
ORDER BY sort_order;