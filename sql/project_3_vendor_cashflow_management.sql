-- Project 3: Vendor & Cash Flow Management (THP)
-- Source table: thp
-- Vendor identity available as lp_vendor/up_vendor IDs in this backup.

USE pims_dummy;

-- Q1/KPI/Business Question: Total spend per vendor (combined lp/up vendor IDs)
WITH vendor_spend AS (
  SELECT lp_vendor AS vendor_id, HireAmount, payable_amt, paid_amt, balance_amt, DelayPenalty, tds_amt, OrderDate
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, HireAmount, payable_amt, paid_amt, balance_amt, DelayPenalty, tds_amt, OrderDate
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  COUNT(*) AS orders,
  SUM(HireAmount) AS total_hire_spend,
  SUM(payable_amt) AS total_payable,
  SUM(paid_amt) AS total_paid,
  SUM(balance_amt) AS total_balance
FROM vendor_spend
GROUP BY vendor_id
ORDER BY total_hire_spend DESC;

-- Q2/KPI: Outstanding payables
SELECT
  SUM(payable_amt) AS total_payable,
  SUM(paid_amt) AS total_paid,
  SUM(balance_amt) AS total_outstanding,
  ROUND(100 * SUM(balance_amt) / NULLIF(SUM(payable_amt), 0), 2) AS outstanding_pct_of_payable
FROM thp;

-- Q3/Business Question: Outstanding payable situation by vendor
WITH vendor_balance AS (
  SELECT lp_vendor AS vendor_id, payable_amt, paid_amt, balance_amt
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, payable_amt, paid_amt, balance_amt
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  SUM(payable_amt) AS total_payable,
  SUM(paid_amt) AS total_paid,
  SUM(balance_amt) AS total_outstanding,
  ROUND(100 * SUM(balance_amt) / NULLIF(SUM(payable_amt), 0), 2) AS outstanding_pct
FROM vendor_balance
GROUP BY vendor_id
ORDER BY total_outstanding DESC;

-- Q4/KPI: Payables aging buckets (based on pending days since OrderDate)
SELECT
  CASE
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 30 THEN '0-30'
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 60 THEN '31-60'
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 90 THEN '61-90'
    ELSE '90+'
  END AS aging_bucket,
  COUNT(*) AS records,
  SUM(balance_amt) AS outstanding_amount
FROM thp
WHERE balance_amt > 0
GROUP BY
  CASE
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 30 THEN '0-30'
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 60 THEN '31-60'
    WHEN DATEDIFF(CURDATE(), DATE(OrderDate)) <= 90 THEN '61-90'
    ELSE '90+'
  END
ORDER BY FIELD(aging_bucket, '0-30', '31-60', '61-90', '90+');

-- Q5/KPI: Average payment cycle in days (proxy for open payables)
-- Exact payment cycle for closed items is not available because payment date is absent in schema.
SELECT
  ROUND(AVG(DATEDIFF(CURDATE(), DATE(OrderDate))), 2) AS avg_open_payment_cycle_days_proxy
FROM thp
WHERE balance_amt > 0;

-- Q6/Business Question: Payment cycle efficiency by vendor (open items proxy)
WITH vendor_open_cycle AS (
  SELECT lp_vendor AS vendor_id, OrderDate, balance_amt
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, OrderDate, balance_amt
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  COUNT(*) AS open_records,
  ROUND(AVG(DATEDIFF(CURDATE(), DATE(OrderDate))), 2) AS avg_open_days,
  SUM(balance_amt) AS total_open_balance
FROM vendor_open_cycle
WHERE balance_amt > 0
GROUP BY vendor_id
ORDER BY avg_open_days DESC, total_open_balance DESC;

-- Q7/KPI/Business Question: Hire rate trend over time
SELECT
  DATE_FORMAT(OrderDate, '%Y-%m') AS order_month,
  ROUND(AVG(hire_per_kg), 4) AS avg_hire_rate_per_kg,
  SUM(HireAmount) AS total_hire_amount,
  COUNT(*) AS orders
FROM thp
GROUP BY DATE_FORMAT(OrderDate, '%Y-%m')
ORDER BY order_month;

-- Q8/KPI: Hire rate per KG by vendor
WITH vendor_rates AS (
  SELECT lp_vendor AS vendor_id, hire_per_kg, HireAmount
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, hire_per_kg, HireAmount
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  COUNT(*) AS orders,
  ROUND(AVG(hire_per_kg), 4) AS avg_hire_rate_per_kg,
  SUM(HireAmount) AS total_hire_amount
FROM vendor_rates
GROUP BY vendor_id
ORDER BY avg_hire_rate_per_kg DESC;

-- Q9/KPI/Business Question: Penalty rate and vendor performance
WITH vendor_penalty AS (
  SELECT lp_vendor AS vendor_id, DelayPenalty, HireAmount
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, DelayPenalty, HireAmount
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  COUNT(*) AS orders,
  SUM(DelayPenalty) AS total_penalty,
  SUM(CASE WHEN DelayPenalty > 0 THEN 1 ELSE 0 END) AS penalized_orders,
  ROUND(100 * SUM(CASE WHEN DelayPenalty > 0 THEN 1 ELSE 0 END) / NULLIF(COUNT(*), 0), 2) AS penalty_frequency_pct,
  ROUND(100 * SUM(DelayPenalty) / NULLIF(SUM(HireAmount), 0), 2) AS penalty_rate_pct_of_hire
FROM vendor_penalty
GROUP BY vendor_id
ORDER BY total_penalty DESC;

-- Q10/Business Question: Vendors dominating spend (concentration)
WITH vendor_spend AS (
  SELECT lp_vendor AS vendor_id, HireAmount
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, HireAmount
  FROM thp
  WHERE up_vendor IS NOT NULL
), ranked AS (
  SELECT
    vendor_id,
    SUM(HireAmount) AS spend,
    ROW_NUMBER() OVER (ORDER BY SUM(HireAmount) DESC) AS rn,
    COUNT(*) OVER () AS vendor_count,
    SUM(SUM(HireAmount)) OVER () AS total_spend
  FROM vendor_spend
  GROUP BY vendor_id
)
SELECT
  SUM(spend) AS top_20pct_vendor_spend,
  MAX(total_spend) AS total_spend,
  ROUND(100 * SUM(spend) / NULLIF(MAX(total_spend), 0), 2) AS top_20pct_vendor_spend_share_pct
FROM ranked
WHERE rn <= CEIL(vendor_count * 0.2);

-- Q11/Business Question: TDS impact by vendor
WITH vendor_tds AS (
  SELECT lp_vendor AS vendor_id, tds_amt, payable_amt, paid_amt
  FROM thp
  WHERE lp_vendor IS NOT NULL
  UNION ALL
  SELECT up_vendor AS vendor_id, tds_amt, payable_amt, paid_amt
  FROM thp
  WHERE up_vendor IS NOT NULL
)
SELECT
  vendor_id,
  SUM(tds_amt) AS total_tds,
  SUM(payable_amt) AS total_payable,
  SUM(paid_amt) AS total_paid,
  ROUND(100 * SUM(tds_amt) / NULLIF(SUM(payable_amt), 0), 2) AS tds_pct_of_payable
FROM vendor_tds
GROUP BY vendor_id
ORDER BY total_tds DESC;
