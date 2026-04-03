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

-- Q1. Vendor Spend Analysis
SELECT 
    lp_vendor AS vendor,
    SUM(HireAmount) AS total_spend
FROM thp
GROUP BY lp_vendor
ORDER BY total_spend DESC;

-- Q2. Outstanding Payables by Vendor
SELECT 
    lp_vendor AS vendor,
    SUM(balance_amt) AS outstanding_amount
FROM thp
GROUP BY lp_vendor
ORDER BY outstanding_amount DESC;

-- Q3. Hire Rate Trend (Year-wise)
SELECT 
    financial_year,
    AVG(hire_per_kg) AS avg_rate
FROM thp
GROUP BY financial_year
ORDER BY financial_year;

-- Q4. Payment Status Analysis
SELECT 
    Status,
    COUNT(*) AS total_transactions,
    SUM(paid_amt) AS total_paid
FROM thp
GROUP BY Status;

-- Q5. Vendor Performance (Penalty)
SELECT 
    lp_vendor AS vendor,
    COUNT(*) AS total_orders,
    SUM(DelayPenalty) AS total_penalty
FROM thp
GROUP BY lp_vendor
ORDER BY total_penalty DESC;