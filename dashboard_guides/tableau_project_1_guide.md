# Tableau Dashboard Guide for Project 1: Revenue & Customer Intelligence (GC)

## Introduction to Tableau
Tableau is a data visualization tool for creating detailed dashboards. It connects to databases and builds interactive reports.

**Key Concepts**:
- **Workbook**: Your project file.
- **Sheets**: Individual charts.
- **Dashboard**: Combines sheets.
- **Data Source**: Connection to data.
- **Dimensions**: Categorical fields (e.g., Customer, City) for grouping.
- **Measures**: Quantitative fields (e.g., Sum of Freight) for calculations.

## Step 1: Install and Open Tableau
1. Download Tableau Desktop from [tableau.com](https://www.tableau.com).
2. Install and open.
3. Sign in (free trial available).

## Step 2: Connect to MySQL
1. Click **Connect** > **To a Server** > **MySQL**.
2. Enter:
   - Server: localhost
   - Database: pims_dummy
   - Username: root
   - Password: Sanjay@123
3. Click **Sign In**.

**Concept**: Live connection updates data automatically.

## Step 3: Load Data with Custom SQL
1. In Data Source tab, drag "New Custom SQL" to canvas.
2. Paste your sql_Verbose query for Project 1 (from project_1_revenue_customer_intelligence_gc.sql).
3. Click **OK**.

**Concept**: Custom SQL runs your query directly.

## Step 4: Understand Dimensions and Measures
- **Dimensions**: Drag to Columns/Rows (e.g., cnr for Customer).
- **Measures**: Drag to Marks (e.g., Freight for SUM).
- **Create Calculated Fields**: Right-click in Data pane > Create > Calculated Field. Use formulas.

**Required Formulas**:
- Total Revenue: `SUM([Freight])`
- Avg Freight: `AVG([Freight])`
- Credit Ratio: `SUM(IF [Payment] = "TBB" OR [Payment] = "TO PAY" THEN [Freight] END) / SUM([Freight])`

## Step 5: Create Sheets
1. Go to Sheet 1.
2. Drag fields to build visuals.

**Sheets**:
- **Sheet 1: Revenue Trends** – Line chart: Month (columns), SUM(Freight) (rows).
- **Sheet 2: Top Customers** – Bar chart: cnr (columns), SUM(Freight) (rows), sort descending.
- **Sheet 3: Route Performance** – Map: FromCity/ToCity, SUM(Freight) as size.
- **Sheet 4: Payment Analysis** – Pie chart: Payment, SUM(Freight).

**Concept**: Dimensions (categories) vs. Measures (numbers).

## Step 7: Professional Layout Design
1. **Arrange Sheets**: Use Tiled layout; Cards top, Charts below.
2. **Colors**: Tableau's default; Edit via Marks card.
3. **Fonts**: Dashboard > Format > Font > 12pt.
4. **Spacing**: Padding 10px; Floating for overlays.
5. **Add Containers**: Vertical/Horizontal for grouping.
6. **Themes**: Apply via Format > Workbook Theme.

**Concept**: Balanced layouts guide the viewer's eye.