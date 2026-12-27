-- Question 3: who is gaining? Same months this year against last year
WITH latest AS (
    SELECT MAX(month) AS last_month FROM registrations
),
sales AS (
    SELECT r.make,
           SUM(CASE WHEN strftime('%Y', r.month) = strftime('%Y', l.last_month)
                    THEN r.number ELSE 0 END) AS cars_now,
           SUM(CASE WHEN strftime('%Y', r.month) = strftime('%Y', l.last_month, '-1 year')
                    THEN r.number ELSE 0 END) AS cars_before
    FROM registrations r
    CROSS JOIN latest l
    WHERE strftime('%m', r.month) <= strftime('%m', l.last_month)
    GROUP BY r.make
),
shares AS (
    SELECT make, cars_before, cars_now,
           100.0 * cars_before / SUM(cars_before) OVER () AS share_before,
           100.0 * cars_now / SUM(cars_now) OVER () AS share_now
    FROM sales
)
SELECT make, cars_before, cars_now,
       ROUND(share_before, 1) AS share_before_pct,
       ROUND(share_now, 1) AS share_now_pct,
       ROUND(share_now - share_before, 1) AS change_in_points,
       RANK() OVER (ORDER BY share_now - share_before DESC) AS gain_rank
FROM shares
WHERE cars_before + cars_now >= 200
ORDER BY gain_rank;
