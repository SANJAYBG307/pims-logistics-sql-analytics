# Power BI Dashboard Guide for Project 1: Revenue & Customer Intelligence (GC)

## Data Scope Aligned to Updated SQL_GPT
Build the dashboard from table gc and match these validated outputs:
- Total revenue, total consignments, total customers
- Payment split by Payment
- Customer revenue using cnr
- Route bookings using FromCity and ToCity
- Delivery proxy using loaded = 'Y'

## Step 1: Connect to MySQL
1. Open Power BI Desktop.
2. Go to Home > Get Data > MySQL database.
3. Enter server and database pims_dummy.
4. Load table gc.

## Step 2: Create Measures
Add these DAX measures:
- Total Revenue = SUM(gc[Freight])
- Total Consignments = COUNTROWS(gc)
- Total Customers = DISTINCTCOUNT(gc[cnr])
- Avg Freight = AVERAGE(gc[Freight])
- Credit Revenue = CALCULATE(SUM(gc[Freight]), gc[Payment] IN {"TBB", "TO PAY"})
- Credit Ratio = DIVIDE([Credit Revenue], [Total Revenue])
- Delivered Count = CALCULATE(COUNTROWS(gc), gc[loaded] = "Y")
- Delivery Percentage = DIVIDE([Delivered Count], [Total Consignments])

## Step 3: Build Visuals
1. KPI Cards: Total Revenue, Total Consignments, Total Customers, Avg Freight, Delivery Percentage.
2. Table: Top customers with cnr and SUM(Freight), sorted descending.
3. Clustered bar chart: Route bookings using FromCity-ToCity and COUNTROWS(gc).
4. Clustered bar chart: Route revenue using FromCity-ToCity and SUM(Freight).
5. Donut chart: Payment split by Payment and SUM(Freight).

## Step 4: Recommended Filters
- Payment
- FromCity
- ToCity

## Step 5: Layout
1. Put KPI cards in the top row.
2. Keep customer table on the left and route charts center-right.
3. Keep payment donut on the right for quick mix view.

This layout matches the corrected Project 1 sql_GPT query logic.