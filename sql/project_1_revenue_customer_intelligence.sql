-- Project 1: Revenue & Customer Intelligence (GC)
-- Source table: gc
-- Field mapping from document terms to available schema:
-- BookingDate   -> Invoicedate (best available date in gc)
-- CompanyCode   -> cnr (consignor/customer name)
-- PaymentTerms  -> Payment
-- Delivered     -> inferred from Remarks in ('D', 'DONE', 'DELIVERED')
-- DeliveryType  -> inferred using DoorDeliveryCharges > 0 (Door) else Godown

USE pims_dummy;

-- Q1/KPI: Total Revenue
SELECT
  SUM(Freight) AS total_revenue
FROM gc;

-- Q2/KPI: Revenue by Customer (%) - Who are the most valuable customers?
SELECT
  COALESCE(NULLIF(cnr, ''), 'UNKNOWN') AS customer,
  SUM(Freight) AS customer_revenue,
  ROUND(100 * SUM(Freight) / NULLIF((SELECT SUM(Freight) FROM gc), 0), 2) AS revenue_pct
FROM gc
GROUP BY COALESCE(NULLIF(cnr, ''), 'UNKNOWN')
ORDER BY customer_revenue DESC;

-- Q3/KPI: Top 20% Customer Contribution (Pareto)
WITH customer_revenue AS (
  SELECT
    COALESCE(NULLIF(cnr, ''), 'UNKNOWN') AS customer,
    SUM(Freight) AS revenue
  FROM gc
  GROUP BY COALESCE(NULLIF(cnr, ''), 'UNKNOWN')
), ranked AS (
  SELECT
    customer,
    revenue,
    ROW_NUMBER() OVER (ORDER BY revenue DESC) AS rn,
    COUNT(*) OVER () AS total_customers,
    SUM(revenue) OVER () AS grand_revenue
  FROM customer_revenue
)
SELECT
  SUM(revenue) AS top_20pct_customer_revenue,
  MAX(grand_revenue) AS total_revenue,
  ROUND(100 * SUM(revenue) / NULLIF(MAX(grand_revenue), 0), 2) AS top_20pct_revenue_contribution_pct
FROM ranked
WHERE rn <= CEIL(total_customers * 0.2);

-- Q4/KPI: Revenue by Route - What are the primary sources of freight revenue?
SELECT
  FromCity,
  ToCity,
  CONCAT(FromCity, ' -> ', ToCity) AS route,
  COUNT(*) AS booking_count,
  SUM(Freight) AS route_revenue
FROM gc
GROUP BY FromCity, ToCity
ORDER BY route_revenue DESC;

-- Q5/Business Question: Which routes generate highest demand?
SELECT
  FromCity,
  ToCity,
  CONCAT(FromCity, ' -> ', ToCity) AS route,
  COUNT(*) AS demand_bookings,
  SUM(ActualQty) AS total_actual_qty,
  SUM(ChargQty) AS total_charged_qty
FROM gc
GROUP BY FromCity, ToCity
ORDER BY demand_bookings DESC, total_actual_qty DESC;

-- Q6/KPI: Credit vs Cash Ratio (based on Payment terms)
SELECT
  CASE
    WHEN UPPER(Payment) IN ('TO PAY', 'TBB') THEN 'CREDIT'
    WHEN UPPER(Payment) IN ('PAID', 'FOC') THEN 'CASH_OR_PREPAID'
    ELSE 'OTHER'
  END AS payment_group,
  COUNT(*) AS shipments,
  SUM(Freight) AS revenue,
  ROUND(100 * SUM(Freight) / NULLIF((SELECT SUM(Freight) FROM gc), 0), 2) AS revenue_pct
FROM gc
GROUP BY
  CASE
    WHEN UPPER(Payment) IN ('TO PAY', 'TBB') THEN 'CREDIT'
    WHEN UPPER(Payment) IN ('PAID', 'FOC') THEN 'CASH_OR_PREPAID'
    ELSE 'OTHER'
  END
ORDER BY revenue DESC;

-- Q7/KPI: On-Time Delivery % (proxy from available columns)
-- True on-time cannot be calculated because delivery timestamp is not present in gc.
-- Proxy here: records with Remarks indicating delivered completion.
SELECT
  ROUND(
    100 * SUM(CASE WHEN UPPER(COALESCE(Remarks, '')) IN ('D', 'DONE', 'DELIVERED') THEN 1 ELSE 0 END)
    / NULLIF(COUNT(*), 0),
    2
  ) AS delivered_completion_pct_proxy,
  SUM(CASE WHEN UPPER(COALESCE(Remarks, '')) IN ('D', 'DONE', 'DELIVERED') THEN 1 ELSE 0 END) AS delivered_like_records,
  COUNT(*) AS total_bookings
FROM gc;

-- Q8/Business Question: Delivery performance split by route (proxy)
SELECT
  FromCity,
  ToCity,
  COUNT(*) AS total_bookings,
  SUM(CASE WHEN UPPER(COALESCE(Remarks, '')) IN ('D', 'DONE', 'DELIVERED') THEN 1 ELSE 0 END) AS delivered_like,
  ROUND(
    100 * SUM(CASE WHEN UPPER(COALESCE(Remarks, '')) IN ('D', 'DONE', 'DELIVERED') THEN 1 ELSE 0 END)
    / NULLIF(COUNT(*), 0),
    2
  ) AS delivered_pct_proxy
FROM gc
GROUP BY FromCity, ToCity
ORDER BY delivered_pct_proxy ASC, total_bookings DESC;

-- Q9/Business Question: Revenue trend by month
SELECT
  DATE_FORMAT(Invoicedate, '%Y-%m') AS booking_month,
  COUNT(*) AS bookings,
  SUM(Freight) AS revenue
FROM gc
WHERE Invoicedate IS NOT NULL
GROUP BY DATE_FORMAT(Invoicedate, '%Y-%m')
ORDER BY booking_month;

-- Q10/Segmentation: Simple RFM model (Recency, Frequency, Monetary)
WITH customer_rfm AS (
  SELECT
    COALESCE(NULLIF(cnr, ''), 'UNKNOWN') AS customer,
    DATEDIFF(CURDATE(), MAX(DATE(Invoicedate))) AS recency_days,
    COUNT(*) AS frequency,
    SUM(Freight) AS monetary
  FROM gc
  GROUP BY COALESCE(NULLIF(cnr, ''), 'UNKNOWN')
)
SELECT
  customer,
  recency_days,
  frequency,
  monetary,
  NTILE(5) OVER (ORDER BY recency_days ASC) AS r_score,
  NTILE(5) OVER (ORDER BY frequency DESC) AS f_score,
  NTILE(5) OVER (ORDER BY monetary DESC) AS m_score
FROM customer_rfm
ORDER BY monetary DESC;

-- Q11/Business Question: Revenue source by inferred delivery type
SELECT
  CASE WHEN COALESCE(DoorDeliveryCharges, 0) > 0 THEN 'DOOR_DELIVERY' ELSE 'GODOWN_OR_STANDARD' END AS delivery_type_proxy,
  COUNT(*) AS bookings,
  SUM(Freight) AS revenue,
  ROUND(100 * SUM(Freight) / NULLIF((SELECT SUM(Freight) FROM gc), 0), 2) AS revenue_pct
FROM gc
GROUP BY CASE WHEN COALESCE(DoorDeliveryCharges, 0) > 0 THEN 'DOOR_DELIVERY' ELSE 'GODOWN_OR_STANDARD' END
ORDER BY revenue DESC;

-- Q12/Business Question: Identify risky customers (credit-heavy and high exposure)
SELECT
  COALESCE(NULLIF(cnr, ''), 'UNKNOWN') AS customer,
  COUNT(*) AS bookings,
  SUM(Freight) AS total_revenue,
  SUM(CASE WHEN UPPER(Payment) IN ('TO PAY', 'TBB') THEN Freight ELSE 0 END) AS credit_revenue,
  ROUND(100 * SUM(CASE WHEN UPPER(Payment) IN ('TO PAY', 'TBB') THEN Freight ELSE 0 END) / NULLIF(SUM(Freight), 0), 2) AS credit_share_pct
FROM gc
GROUP BY COALESCE(NULLIF(cnr, ''), 'UNKNOWN')
HAVING SUM(Freight) > 0
ORDER BY credit_share_pct DESC, total_revenue DESC;
