# Project 3: Vendor & Cash Flow Management (THP Table)

## Objective

Analyze vendor payments, cost trends, and financial efficiency.

## Business Questions Covered

- Which vendors dominate transport spend?
- What is the outstanding payable situation?
- How are hire rates trending?
- How efficient is the payment cycle?
- How do penalties reflect vendor performance?

## Data Required

From THP table:

- Vendor (lp_vendor, up_vendor)
- HireAmount
- payable_amt, paid_amt, balance_amt
- OrderDate
- tds_amt
- DelayPenalty

## Key KPIs

- Total Spend per Vendor
- Outstanding Payables
- Avg Payment Cycle (days)
- Hire Rate per KG
- Penalty Rate

## Analysis Approach

### Step 1: Vendor Spend Analysis
Rank vendors by total payment

### Step 2: Payables Analysis
Outstanding balances
Aging buckets (0–30, 30–60 days)

### Step 3: Rate Trends
Hire rate over time
Vendor comparison

### Step 4: Payment Cycle
Days between order and payment

### Step 5: Penalty Analysis
Frequency and amount
Identify poor-performing vendors

## Expected Insights

- High dependency on few vendors
- Large outstanding liabilities
- Increasing hire rates
- Vendors with frequent penalties

## Deliverables

- Dashboard:
  - Vendor spend ranking
  - Payables aging chart
  - Rate trends
  - Payment cycle
- Financial insights report