# Project 2 Findings Summary

## KPI Results

- Overall Cost per KG: 2.1797
- Best Month by Cost per KG: 2021-11 (0.0000)
- Worst Month by Cost per KG: 2024-06 (20.4000)
- Top Profit Route (Revenue - Cost): BANGALORE -> DAMAN (683,140)
- Lowest Profit Route: BANGALORE -> CHENNAI (-530,951)
- Average Transit Time: 4.90 days
- Top Truck by Trip Count: KA-55-4928 (23 trips)
- Overall Load Factor: 98.55%
- Lowest Load-Factor Route: BANGALORE -> HINDUPUR (92.25%)

## Business Question Answers

1. Which routes are most profitable?
- Most profitable route is BANGALORE -> DAMAN with profit 683,140.

2. How effectively are trucks utilized?
- KA-55-4928 has the highest observed trip utilization (23 trips), indicating higher activity versus other trucks.

3. What are transit time patterns?
- Average transit time is 4.90 days.
- Most delayed route is HYDERABAD -> KALABURAGI with average 27.00 days.

4. What is cost per kg trend?
- Trend range is wide: best month 0.0000 vs worst month 20.4000.
- Indicates inconsistent cost behavior across periods and routes.

5. How efficient is load utilization?
- Overall load factor is strong at 98.55%.
- Lowest route load factor is BANGALORE -> HINDUPUR at 92.25%, indicating relatively higher unused capacity there.

## Note

- Profitability was computed by joining route-level gc freight revenue with route-level gdm hire expense.
- Findings are based on data in pims_dummy.
