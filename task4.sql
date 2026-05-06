WITH task_avg AS (
    SELECT Language, Round(AVG(LifeExpectancy), 4) as avg FROM countrylanguage cl
    JOIN country c ON cl.CountryCode = c.Code
    GROUP BY Language
),
full_popultaion AS (
    SELECT Language, SUM(Population * cl.Percentage / 100.0) as full_popultaion FROM countrylanguage cl
    JOIN country c ON cl.CountryCode = c.Code
    GROUP BY Language
),
my_avg AS (SELECT cl.Language,
                  IFNULL(Round(SUM((LifeExpectancy * Population * cl.Percentage / 100.0) / full_popultaion), 4), 0) as avg
           FROM countrylanguage cl
                    JOIN country c ON cl.CountryCode = c.Code
                    JOIN full_popultaion ON cl.Language == full_popultaion.Language
           GROUP BY cl.Language
)
SELECT my_avg.Language, task_avg.avg as TaskAvgLifeExpectancy, my_avg.avg as MyAvgLifeExpectancy FROM task_avg
JOIN my_avg ON my_avg.Language == task_avg.Language;