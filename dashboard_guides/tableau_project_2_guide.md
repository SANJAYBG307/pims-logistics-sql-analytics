# Tableau Dashboard Guide for Project 2: Operations & Profitability Optimization (GDM)

## Step 1-3: Same as Project 1
Connect to MySQL, use sql_Verbose query for Project 2.

## Step 4: Dimensions and Measures
- **Dimensions**: FromCity, ToCity, TruckNo.
- **Measures**: hire_expense, NetWeight, days_taken.
- **Create Calculated Fields**: Right-click > Create > Calculated Field.

**Required Formulas**:
- Cost per KG: `[hire_expense] / [NetWeight]`
- Avg Transit Time: `AVG([days_taken])`
- Load Factor: `AVG([NetWeight] / [GrossWeight]) * 100`
- Profit: `[Revenue] - [hire_expense]` (if joined).

## Step 5: Create Sheets
**Sheets**:
- **Cost Analysis**: Line chart – GdmDate, SUM(hire_expense).
- **Transit Times**: Box Plot – FromCity, days_taken.
- **Truck Utilization**: Bar chart – TruckNo, COUNT(Trips).
- **Profitability**: Scatter plot – FromCity/ToCity, SUM(Revenue), SUM(Cost).

**Concept**: Box plots show data distribution.

## Step 6: Professional Layout Design
1. **Arrange Sheets**: Grid layout for comparisons.
2. **Colors**: Diverging palette for performance.
3. **Fonts**: Consistent across sheets.
4. **Spacing**: Inner padding for clarity.
5. **Add Legends**: For charts.
6. **Actions**: Dashboard > Actions for interactivity.

**Concept**: Operational dashboards need quick insights.