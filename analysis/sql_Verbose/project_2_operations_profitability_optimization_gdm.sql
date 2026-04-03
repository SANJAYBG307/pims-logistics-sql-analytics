-- Project 2: Operations & Profitability Optimization (GDM)
-- Source tables: gdm, gc (for route-level revenue join)

USE pims_dummy;

-- Q1/KPI: Cost per KG trend
SELECT
  DATE_FORMAT(GdmDate, '%Y-%m') AS gdm_month,
  SUM(hire_expense) AS total_hire_expense,
  SUM(NetWeight) AS total_net_weight,
  ROUND(SUM(hire_expense) / NULLIF(SUM(NetWeight), 0), 4) AS cost_per_kg
FROM gdm
GROUP BY DATE_FORMAT(GdmDate, '%Y-%m')
ORDER BY gdm_month;

-- Q2/KPI: Cost per KG by route
SELECT
  FromCity,
  ToCity,
  CONCAT(FromCity, ' -> ', ToCity) AS route,
  COUNT(*) AS trips,
  SUM(hire_expense) AS total_hire_expense,
  SUM(NetWeight) AS total_net_weight,
  ROUND(SUM(hire_expense) / NULLIF(SUM(NetWeight), 0), 4) AS cost_per_kg
FROM gdm
GROUP BY FromCity, ToCity
ORDER BY cost_per_kg DESC;

-- Q3/KPI/Business Question: Profit per Route (Revenue - Cost)
-- Revenue from gc is aggregated by route and joined to gdm route aggregates.
WITH revenue_by_route AS (
  SELECT
    FromCity,
    ToCity,
    SUM(Freight) AS route_revenue
  FROM gc
  GROUP BY FromCity, ToCity
), cost_by_route AS (
  SELECT
    FromCity,
    ToCity,
    SUM(hire_expense) AS route_cost,
    SUM(NetWeight) AS total_net_weight,
    COUNT(*) AS trips
  FROM gdm
  GROUP BY FromCity, ToCity
)
SELECT
  c.FromCity,
  c.ToCity,
  CONCAT(c.FromCity, ' -> ', c.ToCity) AS route,
  COALESCE(r.route_revenue, 0) AS route_revenue,
  c.route_cost,
  COALESCE(r.route_revenue, 0) - c.route_cost AS route_profit,
  ROUND((COALESCE(r.route_revenue, 0) - c.route_cost) / NULLIF(c.route_cost, 0) * 100, 2) AS profit_margin_pct,
  c.trips,
  c.total_net_weight
FROM cost_by_route c
LEFT JOIN revenue_by_route r
  ON r.FromCity = c.FromCity
 AND r.ToCity = c.ToCity
ORDER BY route_profit DESC;

-- Q4/KPI: Average Transit Time (days)
SELECT
  AVG(days_taken) AS avg_transit_days
FROM gdm
WHERE days_taken IS NOT NULL;

-- Q5/Business Question: Transit time patterns by route
SELECT
  FromCity,
  ToCity,
  COUNT(*) AS trips,
  ROUND(AVG(days_taken), 2) AS avg_days_taken,
  MIN(days_taken) AS min_days_taken,
  MAX(days_taken) AS max_days_taken
FROM gdm
WHERE days_taken IS NOT NULL
GROUP BY FromCity, ToCity
ORDER BY avg_days_taken DESC, trips DESC;

-- Q6/KPI: Delayed routes (using simple threshold days_taken > 7)
SELECT
  FromCity,
  ToCity,
  COUNT(*) AS trips,
  SUM(CASE WHEN days_taken > 7 THEN 1 ELSE 0 END) AS delayed_trips,
  ROUND(100 * SUM(CASE WHEN days_taken > 7 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS delayed_trip_pct
FROM gdm
WHERE days_taken IS NOT NULL
GROUP BY FromCity, ToCity
ORDER BY delayed_trip_pct DESC, trips DESC;

-- Q7/KPI/Business Question: Truck utilization (trips and load per truck)
SELECT
  TruckNo,
  COUNT(*) AS trips,
  SUM(NetWeight) AS total_net_weight,
  ROUND(AVG(NetWeight), 2) AS avg_net_weight_per_trip,
  ROUND(AVG(gc_count), 2) AS avg_gc_count_per_trip
FROM gdm
GROUP BY TruckNo
ORDER BY trips DESC, total_net_weight DESC;

-- Q8/KPI: Truck utilization rate (% share of active trip days)
WITH date_span AS (
  SELECT
    DATEDIFF(MAX(GdmDate), MIN(GdmDate)) + 1 AS total_days
  FROM gdm
), truck_days AS (
  SELECT
    TruckNo,
    COUNT(DISTINCT GdmDate) AS active_days
  FROM gdm
  GROUP BY TruckNo
)
SELECT
  t.TruckNo,
  t.active_days,
  d.total_days,
  ROUND(100 * t.active_days / NULLIF(d.total_days, 0), 2) AS utilization_rate_pct
FROM truck_days t
CROSS JOIN date_span d
ORDER BY utilization_rate_pct DESC, t.active_days DESC;

-- Q9/KPI: Load factor (%) and empty capacity indicators
SELECT
  FromCity,
  ToCity,
  COUNT(*) AS trips,
  SUM(GrossWeight) AS gross_weight,
  SUM(NetWeight) AS net_weight,
  ROUND(100 * SUM(NetWeight) / NULLIF(SUM(GrossWeight), 0), 2) AS load_factor_pct,
  ROUND(100 * (SUM(GrossWeight) - SUM(NetWeight)) / NULLIF(SUM(GrossWeight), 0), 2) AS empty_capacity_pct
FROM gdm
GROUP BY FromCity, ToCity
ORDER BY load_factor_pct ASC;

-- Q10/Business Question: High-volume but low-profit routes
WITH revenue_by_route AS (
  SELECT
    FromCity,
    ToCity,
    SUM(Freight) AS route_revenue
  FROM gc
  GROUP BY FromCity, ToCity
), route_metrics AS (
  SELECT
    g.FromCity,
    g.ToCity,
    SUM(g.NetWeight) AS total_net_weight,
    SUM(g.hire_expense) AS route_cost,
    COALESCE(r.route_revenue, 0) AS route_revenue,
    COALESCE(r.route_revenue, 0) - SUM(g.hire_expense) AS route_profit
  FROM gdm g
  LEFT JOIN revenue_by_route r
    ON r.FromCity = g.FromCity
   AND r.ToCity = g.ToCity
  GROUP BY g.FromCity, g.ToCity, r.route_revenue
), ranked AS (
  SELECT
    FromCity,
    ToCity,
    total_net_weight,
    route_revenue,
    route_cost,
    route_profit,
    NTILE(4) OVER (ORDER BY total_net_weight DESC) AS volume_quartile
  FROM route_metrics
)
SELECT
  FromCity,
  ToCity,
  CONCAT(FromCity, ' -> ', ToCity) AS route,
  total_net_weight,
  route_revenue,
  route_cost,
  route_profit
FROM ranked
WHERE volume_quartile = 1
  AND route_profit <= 0
ORDER BY total_net_weight DESC;
