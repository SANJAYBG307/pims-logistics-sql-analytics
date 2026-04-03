# Project 1 Findings Summary

## KPI Results

- Total Revenue: 2,170,895
- Top Customer by Revenue: SUDARSHAN CHEMPRO P LTD (690,353; 31.80% of total revenue)
- Top 20% Customer Contribution: 89.35% of total revenue
- Top Revenue Route: BANGALORE -> DAMAN (715,115)
- Credit Revenue Share: 98.80%
- Cash/Prepaid Revenue Share: 1.20%
- Delivery Completion Proxy (Remarks in D/DONE/DELIVERED): 68.40%
- Best Revenue Month: 2023-10 (539,460)

## Business Question Answers

1. What are the primary sources of freight revenue?
- Revenue is heavily concentrated in BANGALORE -> DAMAN and a few large customers.
- SUDARSHAN CHEMPRO P LTD alone contributes 31.80% of total freight revenue.

2. Who are the most valuable customers?
- Most valuable customer is SUDARSHAN CHEMPRO P LTD with 690,353 revenue.
- Customer concentration is high: top 20% of customers contribute 89.35%.

3. Which routes generate highest demand?
- Highest demand route by bookings is BANGALORE -> BHIWANDI with 98 bookings.

4. What is the on-time delivery performance?
- True on-time cannot be measured from available schema (no promised vs actual delivery date in gc).
- Delivery-completion proxy from remarks is 68.40%.

5. What is the credit risk based on payment terms?
- Credit exposure is very high: 98.80% of revenue is from TO PAY/TBB terms.
- Top risky customer by credit dependence: SUDARSHAN CHEMPRO P LTD (100% credit share; 690,353 revenue).

## Note

- This project used gc data in pims_dummy.
- Delivery/on-time and delivery-type insights rely on available proxy fields due schema limitations.
