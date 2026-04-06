# Tableau Dashboard Guide for Project 2: Operations & Profitability Optimization (GDM)

## Data Scope Aligned to Updated SQL_GPT
Use gdm for operational KPIs and combine gc for route revenue mapping.

## Step 1: Connect and Load
1. Connect Tableau to MySQL database pims_dummy.
2. Load gdm and gc.
3. Create relationship on FromCity and ToCity.

## Step 2: Calculated Fields
- Total Transport Cost: SUM([hire_expense])
- Cost per KG: SUM([hire_expense]) / SUM([NetWeight])
- Avg Transit Time: AVG([days_taken])
- Total Trips: COUNT([GdmId])
- Avg Load Utilization Percent: AVG([NetWeight] / [GrossWeight]) * 100
- GC Route Revenue: SUM([gc].[Freight])
- GDM Route Cost: SUM([hire_expense])
- Route Profit: [GC Route Revenue] - [GDM Route Cost]

## Step 3: Build Sheets
1. KPI tiles for cost, cost per KG, transit, trips, utilization.
2. Trips per truck bar chart using [TruckNo].
3. Route cost chart using [FromCity]-[ToCity] and SUM([hire_expense]).
4. Avg transit by route chart using AVG([days_taken]).
5. Route profitability table with revenue, cost, and profit.

## Step 4: Interpretation
Route profitability is route-mapped, so use it as directional insight rather than invoice-level profit.