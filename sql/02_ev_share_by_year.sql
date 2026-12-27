-- Question 1: how fast is the EV share growing?
WITH all_years AS (
    SELECT CAST(year AS TEXT) AS period, fuel_group, number
    FROM registrations_annual
    WHERE year >= 2022

    UNION ALL

    -- the current year is not in the annual table yet, so use the months so far
    SELECT strftime('%Y', month) || ' so far' AS period, fuel_group, number
    FROM registrations
    WHERE CAST(strftime('%Y', month) AS INTEGER) >
          (SELECT MAX(year) FROM registrations_annual)
)
SELECT period,
       SUM(number) AS total_cars,
       SUM(CASE WHEN fuel_group = 'Electric' THEN number ELSE 0 END) AS electric_cars,
       ROUND(100.0 * SUM(CASE WHEN fuel_group = 'Electric' THEN number ELSE 0 END)
             / SUM(number), 1) AS ev_share_pct
FROM all_years
GROUP BY period
ORDER BY period;
