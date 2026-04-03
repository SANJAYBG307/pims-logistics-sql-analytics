# Project 1: Revenue & Customer Intelligence (GC Table)

## Objective

Analyze customer behavior, revenue drivers, and service performance to improve growth and retention.

## Business Questions Covered

- What are the primary sources of freight revenue?
- Who are the most valuable customers?
- Which routes generate highest demand?
- What is the on-time delivery performance?
- What is the credit risk based on payment terms?

## Data Required

From GC table:

- BookingDate
- FromCity, ToCity
- CompanyCode (Customer)
- Freight
- Status, Delivered
- PaymentTerms
- DeliveryType

## Key KPIs

- Total Revenue
- Revenue by Customer (%)
- Top 20% Customer Contribution
- On-Time Delivery %
- Revenue by Route
- Credit vs Cash Ratio

## Analysis Approach

### Step 1: Revenue Analysis
Group by customer, route, month
Identify top contributors

### Step 2: Customer Segmentation
Frequency (number of bookings)
Monetary (total freight)
Recency (last booking)

Build a simple RFM model

### Step 3: Route Performance
Volume + revenue by route
Identify high/low demand routes

### Step 4: Delivery Performance
Delivered vs total bookings
Delay analysis

### Step 5: Payment Risk
% revenue from credit customers
Identify risky customers

## Expected Insights

- Top 20% customers contribute majority revenue
- Certain routes dominate business
- Few routes/branches causing delivery delays
- High dependency on credit-based customers

## Deliverables

- Dashboard:
  - Revenue trends
  - Top customers
  - Route heatmap
  - Delivery performance
- SQL queries (group by, joins later)
- Summary report (business recommendations)