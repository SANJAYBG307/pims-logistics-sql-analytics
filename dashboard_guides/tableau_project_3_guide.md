# Tableau Dashboard Guide for Project 3: Vendor & Cash Flow Management (THP)

## Step 1-3: Same as Project 1
Use sql_Verbose query for Project 3.

## Step 4: Dimensions and Measures
- **Dimensions**: lp_vendor, financial_year, Status.
- **Measures**: HireAmount, balance_amt, OrderDate.
- **Create Calculated Fields**: Right-click > Create > Calculated Field.

**Required Formulas**:
- Total Spend: `SUM([HireAmount])`
- Outstanding Payables: `SUM([balance_amt])`
- Avg Payment Cycle: `AVG(DATEDIFF('day', [OrderDate], TODAY()))`
- Hire Rate per KG: `AVG([hire_per_kg])`

## Step 5: Create Sheets
**Sheets**:
- **Vendor Spend**: Treemap – lp_vendor, SUM(HireAmount).
- **Payables Aging**: Bar chart – Aging buckets, SUM(balance_amt).
- **Rate Trends**: Line chart – financial_year, AVG(hire_per_kg).
- **Payment Cycle**: Histogram – DATEDIFF(OrderDate, PaymentDate).

**Concept**: Treemaps show hierarchical data.

## Step 6: Professional Layout Design
1. **Arrange Sheets**: Financial focus; Treemap prominent.
2. **Colors**: Sequential for trends.
3. **Fonts**: Serif for reports.
4. **Spacing**: Compact for data density.
5. **Add Annotations**: For key points.
6. **Export**: Dashboard > Export for sharing.

**Concept**: Financial layouts emphasize accuracy.