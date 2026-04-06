# Vendor & Cash Flow Management Business Understanding

## Business Problem

The THP payment records capture vendor hire amounts, outstanding balances, and payment timing, but the data needs a clean business view to support cash flow monitoring. Finance teams need to know which vendors drive spend, how much remains unpaid, and whether the payment cycle is creating liquidity pressure.

## Stakeholders

* Finance teams, who need payable and cash flow visibility
* Procurement or vendor management teams, who need spend concentration insight
* Management, who need to understand payment risk and working-capital pressure
* Analysts and BI users, who need a consistent reporting layer for vendor analysis

## Business Context

This project focuses on the THP table, which records vendor hire payments, payables, balances, order dates, tax deductions, and delay penalties. It provides the foundation for financial analysis of transport vendor spending and payment efficiency.

## Business Objective

The objective is to measure vendor spend concentration, identify outstanding liabilities, and assess how effectively the business manages its vendor payment cycle. The analysis should also highlight whether delay penalties and hire-rate trends indicate vendor performance or data-quality issues.

## Warehouse Scope

The reporting layer is centered on the THP table and supports analysis across the following business dimensions:

* Vendor, derived from `lp_vendor` and `up_vendor`
* Time, derived from `OrderDate`
* Payment status, derived from `payable_amt`, `paid_amt`, and `balance_amt`

Financial measures such as `HireAmount`, `tds_amt`, and `DelayPenalty` are used to evaluate total spend, tax treatment, and vendor performance.

## Business Questions

* What is the total spend per vendor?
* What is the total outstanding amount?
* How is hire amount trending over time?
* What is the total penalty per vendor?

## KPIs

* Total Vendor Spend: total hire amount paid or accrued to vendors
* Total Outstanding Payables: unpaid balance remaining across vendor records
* Average Payment Cycle (Days): average number of days between order and payment
* Total TDS Deducted: total tax deducted at source across records
* Average Hire Rate per KG: average hire rate where available

## Analytical Focus

The analysis prioritizes vendor concentration, payable aging, payment timing, and spend trends. It also checks for penalty patterns and tax capture consistency to support better cash flow planning and vendor control. These outputs support finance reporting, payable monitoring, and future dashboard development.