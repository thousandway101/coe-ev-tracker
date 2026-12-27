-- Question 2: one row per month, registrations beside COE
WITH reg AS (
    SELECT month,
           SUM(number) AS total_cars,
           SUM(CASE WHEN fuel_group = 'Electric' THEN number ELSE 0 END) AS electric_cars
    FROM registrations
    WHERE month >= '2022-07-01'
    GROUP BY month
),
bids AS (
    SELECT month,
           AVG(CASE WHEN category = 'A' THEN premium END) AS cat_a_premium,
           AVG(CASE WHEN category = 'B' THEN premium END) AS cat_b_premium,
           SUM(CASE WHEN category IN ('A', 'B') THEN quota END) AS car_quota
    FROM coe
    GROUP BY month
)
SELECT reg.month,
       reg.total_cars,
       reg.electric_cars,
       ROUND(1.0 * reg.electric_cars / reg.total_cars, 4) AS ev_share,
       ROUND(bids.cat_a_premium) AS cat_a_premium,
       ROUND(bids.cat_b_premium) AS cat_b_premium,
       bids.car_quota
FROM reg
JOIN bids ON bids.month = reg.month
ORDER BY reg.month;
