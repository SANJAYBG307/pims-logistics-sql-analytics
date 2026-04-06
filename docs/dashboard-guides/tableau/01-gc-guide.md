# Tableau Dashboard Guide for Project 1: Revenue & Customer Intelligence (GC)

## Data Scope Aligned to Updated SQL_GPT
Use table gc and mirror the revised KPI and business question outputs.

## Step 1: Connect to MySQL
1. Connect Tableau to MySQL server.
2. Select database pims_dummy.
3. Load table gc.

## Step 2: Calculated Fields
Create these fields:
- Total Revenue: SUM([Freight])
- Total Consignments: COUNT([Gcid])
- Total Customers: COUNTD([cnr])
- Avg Freight: AVG([Freight])
- Delivered Count: SUM(IF [loaded] = 'Y' THEN 1 ELSE 0 END)
- Delivery Percentage: [Delivered Count] / [Total Consignments]
- Credit Revenue: SUM(IF [Payment] = 'TBB' OR [Payment] = 'TO PAY' THEN [Freight] ELSE 0 END)
- Credit Ratio: [Credit Revenue] / [Total Revenue]

## Step 3: Build Sheets
1. KPI sheet: Revenue, consignments, customers, average freight, delivery percentage.
2. Top customers: [cnr] vs SUM([Freight]), sorted descending.
3. Route bookings: [FromCity] and [ToCity] with COUNT([Gcid]).
4. Route revenue: [FromCity] and [ToCity] with SUM([Freight]).
5. Payment mix: [Payment] with SUM([Freight]).

## Step 4: Dashboard Layout
1. Place KPI tiles on top.
2. Keep customer and route visuals in center.
3. Keep payment mix on right with interactive filters.