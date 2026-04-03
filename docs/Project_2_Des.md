# Project 2: Operations & Profitability Optimization (GDM Table)

## Objective

Evaluate transport efficiency, cost control, and route profitability.

## Business Questions Covered

- Which routes are most profitable?
- How effectively are trucks utilized?
- What are transit time patterns?
- What is cost per kg trend?
- How efficient is load utilization?

## Data Required

From GDM table:

- FromCity, ToCity
- GdmDate
- GrossWeight, NetWeight
- hire_expense
- days_taken
- TruckNo
- gc_count

## Key KPIs

- Cost per KG
- Profit per Route (Revenue – Cost) (join with GC later)
- Avg Transit Time
- Truck Utilization Rate
- Load Factor (%)

## Analysis Approach

### Step 1: Cost Analysis
Cost per kg = hire_expense / NetWeight
Track trends over time

### Step 2: Route Profitability
Join with GC (freight)
Profit = Revenue – Hire Expense

### Step 3: Transit Time
Avg days per route
Identify delayed routes

### Step 4: Fleet Utilization
Trips per truck
Identify idle trucks

### Step 5: Load Utilization
Compare Gross vs Net weight
Identify empty capacity

## Expected Insights

- Some high-volume routes are low-profit
- Trucks not fully utilized
- Certain routes consistently delayed
- Cost inefficiencies in specific routes

## Deliverables

- Dashboard:
  - Cost per kg trend
  - Route profitability
  - Transit time comparison
  - Truck usage
- SQL joins between GC + GDM
- Optimization recommendations