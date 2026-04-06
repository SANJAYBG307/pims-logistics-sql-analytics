# Power BI Dashboard Guide for Project 2: Operations & Profitability Optimization (GDM)

## Data Scope Aligned to Updated SQL_GPT
Use gdm as base and include gc for route-level revenue mapping.

## Step 1: Connect and Load
1. Connect to MySQL database pims_dummy.
2. Load tables gdm and gc.

## Step 2: Create Measures
Add these core measures:
- Total Transport Cost = SUM(gdm[hire_expense])
- Cost per KG = DIVIDE(SUM(gdm[hire_expense]), SUM(gdm[NetWeight]))
- Avg Transit Time = AVERAGE(gdm[days_taken])
- Total Trips = COUNTROWS(gdm)
- Avg Load Utilization Percent = AVERAGE(DIVIDE(gdm[NetWeight], gdm[GrossWeight])) * 100

For route profitability (same logic as updated SQL_GPT), create route key columns in both tables:
- RouteKey = [FromCity] & "|" & [ToCity]

Then create:
- GC Route Revenue = SUM(gc[Freight])
- GDM Route Cost = SUM(gdm[hire_expense])
- Route Profit = [GC Route Revenue] - [GDM Route Cost]

## Step 3: Build Visuals
1. KPI cards: Total Transport Cost, Cost per KG, Avg Transit Time, Total Trips, Avg Load Utilization Percent.
2. Bar chart: Trips per TruckNo.
3. Table: Route profitability with FromCity, ToCity, GC Route Revenue, GDM Route Cost, Route Profit.
4. Bar chart: Cost per route using SUM(hire_expense).
5. Bar chart: Avg transit time per route using AVG(days_taken).

## Step 4: Interpretation Note
Because profitability is based on route-level matching (not shipment-level keys), treat route profit as directional analysis.