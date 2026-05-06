WITH ratio_info AS (
    SELECT Name, Population / (SurfaceArea * 0.386102) as ratio
    FROM country
),
maximum AS (
    SELECT 'maximum' as Metric, ROUND(max(ratio), 2) as Value FROM ratio_info
),
minimum AS (
    SELECT 'minimum' as Metric, ROUND(min(ratio), 2) as Value FROM ratio_info
),
median AS (
    SELECT 'median' as Metric, ROUND(median(ratio), 2) as Value FROM ratio_info
)
SELECT * FROM minimum
UNION
SELECT * FROM maximum
UNION
SELECT * FROM median