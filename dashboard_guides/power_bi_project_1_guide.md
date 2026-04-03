# Power BI Dashboard Guide for Project 1: Revenue & Customer Intelligence (GC)

## Introduction to Power BI
Power BI is a business intelligence tool by Microsoft for creating interactive dashboards. It connects to data sources, visualizes data, and shares insights.

**Key Concepts**:
- **Report**: Your dashboard canvas.
- **Visuals**: Charts, graphs, tables.
- **Fields**: Data columns.
- **Filters**: To narrow data.
- **Dimensions**: Categorical fields (e.g., Customer Name, City) for grouping.
- **Measures**: Quantitative fields (e.g., Sum of Revenue) for calculations.

## Step 1: Install and Open Power BI
1. Download Power BI Desktop from [powerbi.microsoft.com](https://powerbi.microsoft.com).
2. Install and open it.
3. Sign in with a Microsoft account (free).

## Step 2: Connect to MySQL Database
1. In Power BI, click **Home** tab > **Get Data** > **More...**.
2. Select **Database** > **MySQL database** > **Connect**.
3. Enter:
   - Server: localhost (or your MySQL server)
   - Database: pims_dummy
   - Username: root
   - Password: Sanjay@123
4. Click **OK** > **DirectQuery** (for live data) or **Import** (for static data).

**Concept**: DirectQuery pulls live data; Import loads a snapshot.

## Step 3: Load Data from sql_GPT Query
1. In the Navigator window, select tables: gc.
2. Click **Transform Data** to open Power Query.
3. In Power Query, click **Home** > **Advanced Editor**.
4. Paste your sql_GPT query for Project 1 (from project_1_chat_query_gc.sql).
5. Click **Done** > **Close & Apply**.

**Concept**: Power Query cleans/transforms data before loading.

## Step 4: Understand Dimensions and Measures
- **Dimensions**: Drag to Axis/Category (e.g., cnr for Customer, FromCity for Route).
- **Measures**: Drag to Values (e.g., Freight for Sum).
- **Create Measures**: In Fields pane, right-click > New Measure. Use DAX formulas.

**Required Formulas**:
- Total Revenue: `Total Revenue = SUM(gc[Freight])`
- Avg Freight: `Avg Freight = AVERAGE(gc[Freight])`
- Credit Ratio: `Credit Ratio = DIVIDE(SUMX(FILTER(gc, gc[Payment] = "TBB" || gc[Payment] = "TO PAY"), gc[Freight]), SUM(gc[Freight]))`

## Step 5: Build the Dashboard
1. In the Report view, drag fields to create visuals.

**Key Visuals**:
- **Card**: Total Revenue – Drag "Freight" to Card, apply SUM measure.
- **Table**: Top Customers – Dimensions: cnr; Measure: SUM(Freight).
- **Bar Chart**: Revenue by Route – Dimensions: FromCity, ToCity; Measure: SUM(Freight).
- **Line Chart**: Monthly Revenue – Dimension: Invoicedate (grouped by month); Measure: SUM(Freight).
- **Pie Chart**: Payment Breakdown – Dimension: Payment; Measure: SUM(Freight).

2. Add titles: Click visual > Format > Title > Enter name.
3. Add filters: Drag fields to Filters pane (e.g., filter by Payment).

**Concept**: Visuals represent data; interactivity via filters/slicers.

## Step 6: Professional Layout Design
1. **Arrange Visuals**: Place Cards at top, Charts below in a grid (2x2).
2. **Colors**: Use blue theme (Format > Theme > Select blue).
3. **Fonts**: Title: 18pt Bold; Labels: 12pt.
4. **Spacing**: 10px margins; Align left.
5. **Add Background**: Light gray background for readability.
6. **Branding**: Add company logo via Image visual.

**Concept**: Clean layouts improve user experience.

## Tips
- Use DAX for calculations (e.g., SUM for totals).
- Refresh data: Home > Refresh.
- Learn: Power BI has free tutorials.

This creates a summary dashboard for Project 1 KPIs.