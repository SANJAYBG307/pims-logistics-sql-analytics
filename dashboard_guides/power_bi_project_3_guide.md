# Power BI Dashboard Guide for Project 3: Vendor & Cash Flow Management (THP)

## Step 1-2: Same as Project 1
Connect to MySQL, load thp table with sql_GPT query.

## Step 3: Dimensions and Measures
- **Dimensions**: lp_vendor, financial_year, Status (for grouping).
- **Measures**: HireAmount, balance_amt, OrderDate (for calculations).
- **Create Measures**: Right-click > New Measure.

**Required Formulas**:
- Total Spend: `Total Spend = SUM(thp[HireAmount])`
- Outstanding Payables: `Outstanding = SUM(thp[balance_amt])`
- Avg Payment Cycle: `Avg Cycle = AVERAGE(DATEDIFF(TODAY(), thp[OrderDate]))` (approximate).
- Hire Rate per KG: `Avg Rate = AVERAGE(thp[hire_per_kg])`

## Step 4: Build Dashboard
**Visuals**:
- **Card**: Total Spend, Outstanding, Avg Payment Cycle (use measures).
- **Bar Chart**: Vendor Spend – Dimension: lp_vendor; Measure: SUM(HireAmount).
- **Table**: Outstanding by Vendor – Dimension: lp_vendor; Measure: SUM(balance_amt).
- **Line Chart**: Hire Rate Trend – Dimension: financial_year; Measure: Avg Rate.
- **Pie Chart**: Payment Status – Dimension: Status; Measure: SUM(paid_amt).

**Concept**: Trends show changes over time.

## Step 5: Professional Layout Design
1. **Arrange Visuals**: Financial Cards top, Charts in rows.
2. **Colors**: Red theme for alerts (high payables).
3. **Fonts**: Bold for KPIs.
4. **Spacing**: Wide margins for focus.
5. **Add Shapes**: Rectangles for sections.
6. **Tooltips**: Custom tooltips for details.

**Concept**: Financial dashboards need clarity for decisions.