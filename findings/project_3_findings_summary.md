# Project 3 Findings Summary

## KPI Results

- Top Vendor by Spend: Vendor ID 20033 (4,225,000)
- Total Outstanding Payables: 2,044,868
- Outstanding as % of Payables: 47.35%
- Highest Aging Bucket: 90+ days (2,044,868 outstanding)
- Avg Open Payment Cycle (proxy): 1,296.00 days
- Highest Monthly Avg Hire Rate per KG: 2024-06 (20.4000)
- Latest Monthly Avg Hire Rate per KG: 2024-08 (3.2000)
- Top 20% Vendor Spend Share: 74.46%
- Top Vendor Penalty: Vendor ID 21754 with 0 total penalty (no penalty observed)

## Business Question Answers

1. Which vendors dominate transport spend?
- Spend concentration is high.
- Vendor ID 20033 is the top spender (4,225,000).
- Top 20% vendors account for 74.46% of spend.

2. What is the outstanding payable situation?
- Outstanding balance is 2,044,868.
- This is 47.35% of total payable amount.
- Entire observed outstanding is concentrated in 90+ day aging bucket.

3. How are hire rates trending?
- Hire rate peaked at 20.4000 in 2024-06.
- Latest month (2024-08) is lower at 3.2000.

4. How efficient is the payment cycle?
- Open payment cycle proxy is very long at 1,296.00 days.
- This indicates major delay in clearing open balances.

5. How do penalties reflect vendor performance?
- DelayPenalty is effectively zero in observed data.
- Penalty-based differentiation of vendor performance is not available in this sample.

## Note

- Vendor analysis used lp_vendor and up_vendor IDs from thp.
- Payment cycle is a proxy based on current date to OrderDate for records with open balance (no payment date field in schema).
