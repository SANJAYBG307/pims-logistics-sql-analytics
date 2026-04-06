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

-- Profit per route (joining GC and GDM)
-- Assumption: join on FromCity & ToCity (since no unique key provided)

SELECT 
    gdm.FromCity,
    gdm.ToCity,
    SUM(gc.Freight) AS total_revenue,
    SUM(gdm.hire_expense) AS total_cost,
    (SUM(gc.Freight) - SUM(gdm.hire_expense)) AS profit
FROM gdm
JOIN gc 
    ON gdm.FromCity = gc.FromCity 
    AND gdm.ToCity = gc.ToCity
GROUP BY gdm.FromCity, gdm.ToCity
ORDER BY profit DESC;



-- Number of trips per truck (utilization)
SELECT 
    TruckNo,
    COUNT(*) AS total_trips
FROM gdm
GROUP BY TruckNo
ORDER BY total_trips DESC;

-- Cost per route
SELECT 
    FromCity,
    ToCity,
    SUM(hire_expense) AS total_cost
FROM gdm
GROUP BY FromCity, ToCity
ORDER BY total_cost DESC;

-- Average transit time per route
SELECT 
    FromCity,
    ToCity,
    AVG(days_taken) AS avg_days
FROM gdm
GROUP BY FromCity, ToCity
ORDER BY avg_days DESC;

