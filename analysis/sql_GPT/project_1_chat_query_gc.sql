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

-- Total Revenue generated
SELECT 
    SUM(Freight) AS total_revenue
FROM gc;

-- Revenue by customer (top customers)
SELECT 
    cnr AS customer,
    SUM(Freight) AS customer_revenue
FROM gc
GROUP BY cnr
ORDER BY customer_revenue DESC;

-- Number of bookings per route (demand)
SELECT 
    FromCity,
    ToCity,
    COUNT(*) AS total_bookings
FROM gc
GROUP BY FromCity, ToCity
ORDER BY total_bookings DESC;

-- Delivery success rate
SELECT 
    COUNT(*) AS total_bookings,
    SUM(CASE WHEN loaded = 'Y' THEN 1 ELSE 0 END) AS delivered_count,
    (SUM(CASE WHEN loaded = 'Y' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS delivery_percentage
FROM gc;

-- Revenue split by payment terms (cash vs credit)
SELECT 
    Payment,
    SUM(Freight) AS revenue
FROM gc
GROUP BY Payment;











