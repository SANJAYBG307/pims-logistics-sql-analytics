# Power BI Dashboard Guide for Project 2: Operations & Profitability Optimization (GDM)

## Introduction to Power BI (Continued)
Building on Project 1, focus on operational KPIs.

## Step 1: Open Power BI and Connect
Same as Project 1, connect to MySQL pims_dummy.

## Step 2: Load Data
1. Select gdm table.
2. In Power Query, paste sql_GPT query for Project 2.
3. Close & Apply.

## Step 3: Dimensions and Measures
- **Dimensions**: FromCity, ToCity, TruckNo (for grouping).
- **Measures**: hire_expense, NetWeight, days_taken (for calculations).
- **Create Measures**: Right-click in Fields > New Measure.

**Required Formulas**:
- Cost per KG: `Cost per KG = DIVIDE(SUM(gdm[hire_expense]), SUM(gdm[NetWeight]))`
- Avg Transit Time: `Avg Transit = AVERAGE(gdm[days_taken])`
- Load Factor: `Load Factor = AVERAGE(DIVIDE(gdm[NetWeight], gdm[GrossWeight])) * 100`

## Step 4: Build Dashboard
**Visuals**:
- **Card**: Total Cost, Avg Transit Time, Load Factor (use measures).
- **Bar Chart**: Trips per Truck – Dimension: TruckNo; Measure: COUNT(gdm[TruckNo]).
- **Line Chart**: Cost per KG by Route – Dimensions: FromCity, ToCity; Measure: Cost per KG.
- **Table**: Route Profitability – Dimensions: FromCity, ToCity; Measures: Revenue (from joined GC), Cost.
- **Gauge**: Load Utilization – Measure: Load Factor.

**Concept**: Gauges show progress toward goals.

## Step 6: Professional Layout Design
1. **Arrange Visuals**: Cards top-left, Bar/Line charts center, Table bottom.
2. **Colors**: Green theme for efficiency.
3. **Fonts**: Consistent 14pt for titles.
4. **Spacing**: Equal padding; Group related visuals.
5. **Add Icons**: Use KPI icons for Cards.
6. **Responsive**: Ensure mobile view (View > Mobile Layout).

**Concept**: Professional designs highlight key metrics.