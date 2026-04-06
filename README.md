# PIMS Analytics: Revenue, Operations & Vendor Management

## 📊 Project Overview

This repository showcases advanced SQL-based data analysis projects for a logistics and transportation company (PIMS - Performance Information Management System). As a data analyst, I designed and executed comprehensive analyses across three core business domains: Revenue & Customer Intelligence, Operations & Profitability Optimization, and Vendor & Cash Flow Management.

The projects demonstrate expertise in transforming raw transactional data into actionable business insights, utilizing complex SQL queries, data modeling, and analytical storytelling.

## 🎯 Business Context

In the competitive logistics industry, data-driven decision-making is crucial for optimizing revenue streams, operational efficiency, and financial health. This project analyzes data from three interconnected tables:
- **GC (Goods Consignment)**: Customer transactions and revenue data
- **GDM (Goods Dispatch Management)**: Operational logistics and cost data
- **THP (Transport Hire Payments)**: Vendor payments and financial flows

## 🛠️ Technical Skills Demonstrated

- **SQL Mastery**: Complex queries with JOINs, aggregations, window functions, and subqueries
- **Data Analysis**: KPI development, trend analysis, segmentation, and predictive insights
- **Business Intelligence**: Revenue optimization, cost control, and risk assessment
- **Database Management**: MySQL query optimization and data relationship modeling
- **Analytical Thinking**: Translating business questions into technical solutions
- **Reporting**: Structured findings with visualizations and recommendations

## 📁 Project Structure

```
pims_gc_gdm_thp_Projects/
├── sql/
│   └── kpi-analysis/            # Canonical SQL analysis scripts
│       ├── 01-gc-revenue-customer-intelligence.sql
│       ├── 02-gdm-operations-profitability.sql
│       └── 03-thp-vendor-cashflow.sql
├── docs/
│   ├── business-understanding/  # Business scope, KPIs, and questions
│   │   ├── 01-gc-revenue-customer-intelligence.md
│   │   ├── 02-gdm-operations-profitability.md
│   │   └── 03-thp-vendor-cashflow.md
│   └── dashboard-guides/
│       ├── power-bi/
│       └── tableau/
├── reports/
│   └── findings/                # Query-result-aligned findings
│       ├── 01-gc-revenue-customer-intelligence-findings.md
│       ├── 02-gdm-operations-profitability-findings.md
│       └── 03-thp-vendor-cashflow-findings.md
└── README.md                    # This file
```

### Key Deliverables

- **Analytical Queries**: 3 standardized SQL scripts mapped to project KPIs and business questions
- **Findings Reports**: 3 findings files aligned 1:1 with SQL output sections
- **Documentation**: 3 business-understanding files plus Power BI and Tableau guide files

## 🚀 Projects Overview

### 1. Revenue & Customer Intelligence (GC Table)
**Objective**: Optimize revenue streams and enhance customer relationships through data-driven insights.

**KPI set (exact from SQL)**:
- Total Revenue
- Total Number of Consignments
- Total Customers (Consignor)
- Credit vs Cash Ratio (Payment Type)
- Average Freight per Consignment

**Business questions (exact from SQL)**:
- Total Revenue generated
- Revenue by customer (top customers)
- Number of bookings per route (demand)
- Delivery success rate
- Revenue split by payment terms (cash vs credit)

**Impact**: Confirmed total revenue of 2,170,895 with 98.80% credit-linked revenue, highlighting receivables risk.

### 2. Operations & Profitability Optimization (GDM Table)
**Objective**: Streamline logistics operations and maximize profitability through efficiency improvements.

**KPI set (exact from SQL)**:
- Total Transport Cost
- Average Cost per KG
- Average Transit Time
- Total Trips (Dispatch Count)
- Average Load Utilization

**Business questions (exact from SQL)**:
- Profit per route (joining GC and GDM)
- Number of trips per truck (utilization)
- Cost per route
- Average transit time per route

**Impact**: Revealed 98.59% average load utilization with strong route-level cost and profit variation.

### 3. Vendor & Cash Flow Management (THP Table)
**Objective**: Optimize vendor relationships and improve cash flow management.

**KPI set (exact from SQL)**:
- Total Vendor Spend
- Total Outstanding Payables
- Average Payment Cycle (Days)
- Total TDS Deducted
- Average Hire Rate per KG

**Business questions (exact from SQL)**:
- Total spend per vendor
- Total outstanding amount
- Hire amount trend over time
- Total penalties per vendor

**Impact**: Uncovered a 1,310.3240-day average payment cycle and high vendor concentration risk.

## 📈 Key Achievements

- **Data Volume**: Analyzed 250+ consignments, 89 customers, 250 trips
- **Financial Impact**: Identified $2.17M revenue with $3.86M transport costs
- **Efficiency Gains**: 98.59% load utilization with 4.9-day average transit
- **Risk Mitigation**: 98.8% credit exposure requiring payment strategy overhaul
- **Query Complexity**: Advanced SQL with multi-table JOINs and analytical functions

## 🔧 Technologies & Tools

- **Database**: MySQL 8.0
- **Query Language**: SQL (DDL, DML, Analytical Functions)
- **Analysis Tools**: MySQL Workbench, Command Line
- **Version Control**: Git
- **Documentation**: Markdown

## 🏃‍♂️ How to Reproduce

1. **Prerequisites**:
   - MySQL Server installed and running
   - Access to `pims_dummy` database
   - MySQL client (Workbench or CLI)

2. **Setup Database**:
   ```sql
   USE pims_dummy;
   -- Ensure tables gc, gdm, thp exist with sample data
   ```

3. **Execute Analyses**:
   ```bash
   # PowerShell-safe execution for concise KPI scripts
   mysql -u root -p -e "source sql/kpi-analysis/01-gc-revenue-customer-intelligence.sql"
   mysql -u root -p -e "source sql/kpi-analysis/02-gdm-operations-profitability.sql"
   mysql -u root -p -e "source sql/kpi-analysis/03-thp-vendor-cashflow.sql"
   ```

4. **Review Results**:
   - Check `reports/findings/` for comprehensive insights
   - Validate that each findings section mirrors the SQL script query sequence
   - Use dashboard guides under `docs/dashboard-guides/` to create aligned Power BI and Tableau views

## 📋 Database Schema

- **GC Table**: Customer bookings, revenue, payments, routes
- **GDM Table**: Dispatch details, costs, transit times, fleet data
- **THP Table**: Vendor payments, outstanding balances, hire rates

## 🤝 Connect

This project demonstrates real-world data analysis skills applicable to logistics, e-commerce, and supply chain industries. For questions or collaborations, feel free to reach out.

---

*Built with expertise in SQL analytics and business intelligence. Showcasing the power of data in driving operational excellence.*