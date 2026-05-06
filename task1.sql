WITH letters AS (
    SELECT substr(Code, 1, 1) as First, substr(Code, 2, 1) as Second, substr(Code, 3, 1) as Third
    FROM country
),
first_letters AS (
    SELECT DISTINCT First
    FROM letters
    ORDER BY First
),
second_letters AS (
    SELECT DISTINCT Second
    FROM letters
    ORDER BY Second
),
third_letters AS (
    SELECT DISTINCT Third
    FROM letters
    ORDER BY Third
),
first_skip AS (
    SELECT char(unicode(current) + 1) as first_skip
    FROM (
        SELECT
            First AS current,
            LEAD(First, 1) OVER (ORDER BY First) AS next
        FROM first_letters
    )
    WHERE unicode(next) != unicode(current) + 1
),
second_skip AS (
    SELECT char(unicode(current) + 1) as second_skip
    FROM (
        SELECT
            Second AS current,
            LEAD(Second, 1) OVER (ORDER BY Second) AS next
        FROM second_letters
    )
    WHERE unicode(next) != unicode(current) + 1
),
third_skip AS (
    SELECT char(unicode(current) + 1) as third_skip
    FROM (
        SELECT
            Third AS current,
            LEAD(Third, 1) OVER (ORDER BY Third) AS next
        FROM third_letters
    )
    WHERE unicode(next) != unicode(current) + 1
)
SELECT * FROM first_skip
CROSS JOIN second_skip
CROSS JOIN third_skip