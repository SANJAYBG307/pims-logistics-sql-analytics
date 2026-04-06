# Revenue & Customer Intelligence Business Understanding

## Business Problem

The GC transaction data contains the core revenue and customer activity records for the business, but it is not arranged for fast and consistent analysis. Management needs a reliable reporting view that explains how revenue is generated, which customers and routes drive volume, and how payment terms affect cash collection risk.

## Stakeholders

* Management, who need a clear view of revenue concentration and growth drivers
* Sales teams, who need customer and route performance insight
* Operations teams, who need service and delivery performance visibility
* Analysts and BI users, who need a clean reporting layer for trend analysis and dashboards

## Business Context

This project focuses on the GC table, which captures customer bookings, freight revenue, route movement, delivery status, and payment terms. The table supports commercial analysis across customers, routes, and order timing.

## Business Objective

The goal is to understand what drives freight revenue and customer demand, while also measuring service performance and credit exposure. The analysis should help identify high-value customers, important routes, and risk areas in collections and delivery tracking.


## Business Questions

* What is the total revenue generated?
* Which customers generate the highest revenue?
* Which routes generate the most bookings?
* What is the delivery success rate?
* What is the revenue split by payment terms?

## KPIs

* Total Revenue: total freight value generated across all bookings
* Total Consignments: total number of bookings recorded in GC
* Total Customers (Consignor): total number of distinct consignors or customer codes
* Credit vs Cash Ratio (Payment Type): revenue and booking split across Payment values such as TBB, TO PAY, PAID, and FOC
* Average Freight per Consignment: average revenue generated per booking

## Analytical Focus

The analysis prioritizes total revenue, customer concentration, route demand, delivery success, and payment segmentation. Delivery status data is also reviewed to identify whether operational tracking is reliable enough for SLA or service reporting. These outputs support KPI tracking, sales reporting, and future dashboard development.