USE pims_dummy;

/* PROJECT 2: GDM — Operations & Profitability */

/* KPI's */
-- 1. Total Transport Cost
SELECT SUM(hire_expense) AS total_transport_cost
FROM gdm;

-- 2. Average Cost per KG
SELECT 
    SUM(hire_expense) / NULLIF(SUM(NetWeight), 0) AS cost_per_kg
FROM gdm;

-- 3. Average Transit Time
SELECT 
    AVG(days_taken) AS avg_transit_days
FROM gdm
WHERE days_taken IS NOT NULL;

-- 4. Total Trips (Dispatch Count)
SELECT COUNT(*) AS total_trips
FROM gdm;

-- 5. Average Load Utilization
SELECT 
    AVG(NetWeight / NULLIF(GrossWeight,0)) * 100 AS avg_load_utilization_percent
FROM gdm;

/* Business Questions */

-- Q1. Route Profitability (Join with GC)
SELECT 
    g.FromCity,
    g.ToCity,
    SUM(gc.Freight) AS total_revenue,
    SUM(g.hire_expense) AS total_cost,
    SUM(gc.Freight) - SUM(g.hire_expense) AS profit
FROM gdm g
JOIN gc ON g.GdmId = gc.GdmId
GROUP BY g.FromCity, g.ToCity
ORDER BY profit DESC;

-- Alternative query Q1
SELECT 
    r.FromCity,
    r.ToCity,
    r.total_revenue,
    c.total_cost,
    (r.total_revenue - c.total_cost) AS approx_profit
FROM 
(
    SELECT 
        FromCity,
        ToCity,
        SUM(Freight) AS total_revenue
    FROM gc
    GROUP BY FromCity, ToCity
) r
LEFT JOIN
(
    SELECT 
        FromCity,
        ToCity,
        SUM(hire_expense) AS total_cost
    FROM gdm
    GROUP BY FromCity, ToCity
) c
ON r.FromCity = c.FromCity AND r.ToCity = c.ToCity
ORDER BY approx_profit DESC;

-- Q2. Fleet Utilization (Trips per Truck)
SELECT 
    TruckNo,
    COUNT(*) AS total_trips
FROM gdm
GROUP BY TruckNo
ORDER BY total_trips DESC;

-- Q3. Transit Time by Route
SELECT 
    FromCity,
    ToCity,
    AVG(days_taken) AS avg_days
FROM gdm
WHERE days_taken IS NOT NULL
GROUP BY FromCity, ToCity
ORDER BY avg_days DESC;

-- Q4. Cost per KG by Route
SELECT 
    FromCity,
    ToCity,
    SUM(hire_expense) / NULLIF(SUM(NetWeight),0) AS cost_per_kg
FROM gdm
GROUP BY FromCity, ToCity
ORDER BY cost_per_kg DESC;

-- Q5. Load Efficiency (Empty Capacity)
SELECT 
    TruckNo,
    SUM(GrossWeight) AS total_capacity,
    SUM(NetWeight) AS used_capacity,
    (SUM(NetWeight) / NULLIF(SUM(GrossWeight),0)) * 100 AS utilization_percent
FROM gdm
GROUP BY TruckNo
ORDER BY utilization_percent ASC;



SELECT COUNT(*) 
FROM gc 
WHERE GdmId IS NOT NULL;

SELECT COUNT(*) 
FROM gc gc
JOIN gdm g 
ON gc.GdmId = g.GdmId;