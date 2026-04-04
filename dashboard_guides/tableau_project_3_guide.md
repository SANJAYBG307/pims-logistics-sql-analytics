# Tableau Dashboard Guide for Project 3: Vendor & Cash Flow Management (THP)

## Data Scope Aligned to Updated SQL_GPT
Use thp and reproduce the revised KPIs and business questions.

## Step 1: Connect and Load
1. Connect Tableau to MySQL database pims_dummy.
2. Load table thp.

## Step 2: Calculated Fields
- Total Spend: SUM([HireAmount])
- Outstanding Payables: SUM([balance_amt])
- Avg Payment Cycle Days: AVG(DATEDIFF('day', [OrderDate], TODAY()))
- Total TDS: SUM([tds_amt])
- Avg Hire Rate per KG: AVG([hire_per_kg])
- Total Penalty: SUM([DelayPenalty])
- Month: DATETRUNC('month', [OrderDate])

## Step 3: Build Sheets
1. KPI tiles for spend, outstanding, payment cycle, TDS, hire rate.
2. Vendor spend bar chart by [lp_vendor] and SUM([HireAmount]).
3. Monthly trend line chart with [Month] and AVG([HireAmount]).
4. Penalty by vendor bar chart using SUM([DelayPenalty]).
5. Optional outstanding by vendor table for finance follow-up.

## Step 4: Dashboard Layout
1. KPI row on top.
2. Vendor spend and monthly trend as primary center visuals.
3. Penalty and outstanding visuals on bottom row.