# Project 2 GPT Findings Summary

## KPI's

### 1. Total Transport Cost

- Total Transport Cost: 3,858,332

### 2. Average Cost per KG

- Average Cost per KG: 2.1797

### 3. Average Transit Time

- Average Transit Time: 4.9036 days

### 4. Total Trips

- Total Trips: 250

### 5. Average Load Utilization

- Average Load Utilization: 98.58559782%

## Business Questions

### 1. Profit per route after joining GC and GDM

- BANGALORE -> PUNE: Revenue 506,000, Cost 188,031, Profit 317,969
- BANGALORE -> MUMBAI: Revenue 1,908,000, Cost 1,905,200, Profit 2,800
- NELLORE -> NELLORE: Revenue 24,572, Cost 61,200, Profit -36,628
- BANGALORE -> HYDERABAD: Revenue 26,000, Cost 66,000, Profit -40,000
- BANGALORE -> DAMAN: Revenue 715,115, Cost 831,350, Profit -116,235
- BANGALORE -> CHENNAI: Revenue 5,076,030, Cost 19,544,911, Profit -14,468,881
- BANGALORE -> BHIWANDI: Revenue 12,290,520, Cost 70,874,188, Profit -58,583,668

### 2. Number of trips per truck

- KA-55-4928: 23 trips
- KA-01-AE-1642: 13 trips
- KA-01-0922: 10 trips
- KA-41-B-7240: 10 trips
- AP-39-TZ-6852: 8 trips
- AP-39-UB-8294: 7 trips
- KA-51-AB-8504: 6 trips
- KA-51-AB-8510: 6 trips
- KA-54-3288: 6 trips
- TN-60-X-4446: 3 trips

### 3. Cost per route

- BANGALORE -> BHIWANDI: 723,206
- BANGALORE -> CHENNAI: 630,481
- BANGALORE -> COCHIN: 284,707
- BANGALORE -> MUMBAI: 238,150
- BANGALORE -> PUNE: 188,031
- BANGALORE -> MYSORE: 123,491
- BANGALORE -> MADURAI: 115,972
- BANGALORE -> ORAGADAM: 105,460
- BANGALORE -> AHMEDABAD: 99,000
- BANGALORE -> MANGALORE: 95,335

### 4. Average transit time per route

- HYDERABAD -> KALABURAGI: 27.0000 days
- BANGALORE -> VISAKHAPATNAM: 27.0000 days
- HYDERABAD -> BANGALORE: 25.5000 days
- BANGALORE -> VASAI: 23.0000 days
- BANGALORE -> KOPPAL: 22.0000 days
- BANGALORE -> AHMEDABAD: 21.0000 days
- BANGALORE -> BHUJ: 21.0000 days
- BANGALORE -> DINDUGAL: 20.0000 days
- NELLORE -> NELLORE: 17.5000 days
- BANGALORE -> MANGALORE: 16.8000 days

## Suggestions

- Review high-cost, high-volume routes such as BANGALORE -> BHIWANDI and BANGALORE -> CHENNAI for cost control.
- Rebalance truck allocation because a small group of trucks is handling the highest trip counts.
- Investigate routes with long transit times, especially HYDERABAD -> KALABURAGI and BANGALORE -> VISAKHAPATNAM.
- Treat route profitability as directional because it is based on a FromCity-ToCity join between GC and GDM.