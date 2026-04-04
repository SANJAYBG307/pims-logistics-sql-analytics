USE pims_dummy;

/* PROJECT 3: THP — Vendor & Payment Analysis */

/* KPI's */
-- 1. Total Vendor Spend
SELECT SUM(HireAmount) AS total_vendor_spend
FROM thp;

-- 2. Total Outstanding Payables
SELECT SUM(balance_amt) AS total_outstanding
FROM thp;

-- 3. Average Payment Cycle (Days)
SELECT 
    AVG(DATEDIFF(CURDATE(), OrderDate)) AS avg_payment_days
FROM thp;

-- 4. Total TDS Deducted
SELECT SUM(tds_amt) AS total_tds
FROM thp;

-- 5. Average Hire Rate per KG
SELECT AVG(hire_per_kg) AS avg_hire_rate
FROM thp;

/* Business Questions */

-- Total spend per vendor
SELECT 
    lp_vendor AS vendor,
    SUM(HireAmount) AS total_spend
FROM thp
GROUP BY lp_vendor
ORDER BY total_spend DESC;


-- Total outstanding amount
SELECT 
    SUM(balance_amt) AS total_outstanding
FROM thp;


-- Hire amount trend over time
SELECT 
    DATE_FORMAT(OrderDate, '%Y-%m') AS month,
    AVG(HireAmount) AS avg_hire_amount
FROM thp
GROUP BY month
ORDER BY month;


-- Total penalties per vendor
SELECT 
    lp_vendor AS vendor,
    SUM(DelayPenalty) AS total_penalty
FROM thp
GROUP BY lp_vendor
ORDER BY total_penalty DESC;