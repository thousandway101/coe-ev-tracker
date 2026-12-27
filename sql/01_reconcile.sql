-- Do the monthly rows add up to LTA's own annual totals?
WITH monthly AS (
    SELECT CAST(strftime('%Y', month) AS INTEGER) AS year,
           SUM(number) AS from_monthly
    FROM registrations
    GROUP BY year
),
yearly AS (
    SELECT year, SUM(number) AS from_annual
    FROM registrations_annual
    GROUP BY year
)
SELECT m.year, m.from_monthly, y.from_annual,
       m.from_monthly - y.from_annual AS difference
FROM monthly m
JOIN yearly y ON y.year = m.year
ORDER BY m.year;
