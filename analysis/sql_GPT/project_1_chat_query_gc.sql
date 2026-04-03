USE pims_dummy;

/* PROJECT 1: GC (Revenue & Customer Analysis) */

/* KPI's */
-- 1: Total Revenue
SELECT 
    SUM(Freight) AS total_revenue
FROM gc;

-- 2: Total Number of Consignments
SELECT 
    COUNT(*) AS total_consignments
FROM gc;

-- 3. Total Customers (Consignor)
SELECT COUNT(DISTINCT cnr) AS total_customers
FROM gc;

-- 4. Credit vs Cash Ratio (Payment Type)
SELECT 
    Payment,
    COUNT(*) AS total_count,
    SUM(Freight) AS total_revenue
FROM gc
GROUP BY Payment;

-- 5. Average Freight per Consignment
SELECT 
    AVG(Freight) AS avg_freight
FROM gc;

/* Business Questions */

-- Q1. Revenue by Customer (Top Customers)
SELECT 
    cnr AS customer,
    SUM(Freight) AS total_revenue
FROM gc
GROUP BY cnr
ORDER BY total_revenue DESC
LIMIT 10;

-- Q2. Customer Segmentation (Frequency + Revenue)
SELECT 
    cnr AS customer,
    COUNT(*) AS total_bookings,
    SUM(Freight) AS total_revenue
FROM gc
GROUP BY cnr
ORDER BY total_revenue DESC;

-- Q3. Route Analysis (Volume + Revenue)
SELECT 
    FromCity,
    ToCity,
    COUNT(*) AS total_shipments,
    SUM(Freight) AS total_revenue
FROM gc
GROUP BY FromCity, ToCity
ORDER BY total_shipments DESC;

-- Q4. Delivery Performance (Using GDM link)
SELECT 
    COUNT(*) AS total_gc,
    SUM(CASE WHEN GdmId IS NOT NULL THEN 1 ELSE 0 END) AS dispatched_gc
FROM gc;

-- Q5. Monthly Revenue Trend
SELECT 
    DATE_FORMAT(Invoicedate, '%Y-%m') AS month,
    SUM(Freight) AS monthly_revenue
FROM gc
WHERE Invoicedate IS NOT NULL
GROUP BY month
ORDER BY month;








