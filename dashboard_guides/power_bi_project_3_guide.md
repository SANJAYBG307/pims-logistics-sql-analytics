# Power BI Dashboard Guide for Project 3: Vendor & Cash Flow Management (THP)

## Data Scope Aligned to Updated SQL_GPT
Use thp and match these corrected outputs:
- Total vendor spend
- Total outstanding payables
- Average payment cycle from OrderDate
- Total TDS and average hire rate per KG
- Spend by vendor, monthly hire amount trend, and penalties by vendor

## Step 1: Connect and Load
1. Connect to MySQL database pims_dummy.
2. Load table thp.

## Step 2: Create Measures
- Total Spend = SUM(thp[HireAmount])
- Outstanding = SUM(thp[balance_amt])
- Avg Payment Cycle Days = AVERAGEX(thp, DATEDIFF(thp[OrderDate], TODAY(), DAY) * -1)
- Total TDS = SUM(thp[tds_amt])
- Avg Hire Rate per KG = AVERAGE(thp[hire_per_kg])
- Total Penalty = SUM(thp[DelayPenalty])

Create Month label for trend:
- Month = FORMAT(thp[OrderDate], "yyyy-MM")

## Step 3: Build Visuals
1. KPI cards: Total Spend, Outstanding, Avg Payment Cycle Days, Total TDS, Avg Hire Rate per KG.
2. Bar chart: Vendor spend by lp_vendor using SUM(HireAmount).
3. Card/Table: Outstanding amount (total and by vendor if needed).
4. Line chart: Monthly average hire amount using Month and AVERAGE(HireAmount).
5. Bar chart: Penalty by vendor using SUM(DelayPenalty).

## Step 4: Layout
1. Place KPI cards in first row.
2. Keep vendor spend and monthly trend as primary charts.
3. Keep penalty chart as monitoring visual (expected near zero based on current data).