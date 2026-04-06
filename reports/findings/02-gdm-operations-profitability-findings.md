# Project 2 Findings Summary

## 📊 KPI Dashboard

| KPI | Value |
|---|---:|
| Total Transport Cost | 3,858,332 |
| Average Cost per KG | 2.1797 |
| Average Transit Time | 4.9036 days |
| Total Trips | 250 |
| Average Load Utilization | 98.58559782% |

## ❓ Business Questions and Answers

### 1. Profit per Route (GC + GDM Join)

| Route | Total Revenue | Total Cost | Profit |
|---|---:|---:|---:|
| BANGALORE -> PUNE | 506,000 | 188,031 | 317,969 |
| BANGALORE -> MUMBAI | 1,908,000 | 1,905,200 | 2,800 |
| NELLORE -> NELLORE | 24,572 | 61,200 | -36,628 |
| BANGALORE -> HYDERABAD | 26,000 | 66,000 | -40,000 |
| BANGALORE -> DAMAN | 715,115 | 831,350 | -116,235 |
| BANGALORE -> CHENNAI | 5,076,030 | 19,544,911 | -14,468,881 |
| BANGALORE -> BHIWANDI | 12,290,520 | 70,874,188 | -58,583,668 |

### 2. Number of Trips per Truck (Top)

| Rank | Truck No | Trips |
|---:|---|---:|
| 1 | KA-55-4928 | 23 |
| 2 | KA-01-AE-1642 | 13 |
| 3 | KA-01-0922 | 10 |
| 4 | KA-41-B-7240 | 10 |
| 5 | AP-39-TZ-6852 | 8 |
| 6 | AP-39-UB-8294 | 7 |
| 7 | KA-51-AB-8504 | 6 |
| 8 | KA-51-AB-8510 | 6 |
| 9 | KA-54-3288 | 6 |
| 10 | TN-60-X-4446 | 3 |

### 3. Cost per Route (Top)

| Rank | Route | Total Cost |
|---:|---|---:|
| 1 | BANGALORE -> BHIWANDI | 723,206 |
| 2 | BANGALORE -> CHENNAI | 630,481 |
| 3 | BANGALORE -> COCHIN | 284,707 |
| 4 | BANGALORE -> MUMBAI | 238,150 |
| 5 | BANGALORE -> PUNE | 188,031 |
| 6 | BANGALORE -> MYSORE | 123,491 |
| 7 | BANGALORE -> MADURAI | 115,972 |
| 8 | BANGALORE -> ORAGADAM | 105,460 |
| 9 | BANGALORE -> AHMEDABAD | 99,000 |
| 10 | BANGALORE -> MANGALORE | 95,335 |

### 4. Average Transit Time per Route (Top)

| Rank | Route | Avg Days |
|---:|---|---:|
| 1 | HYDERABAD -> KALABURAGI | 27.0000 |
| 2 | BANGALORE -> VISAKHAPATNAM | 27.0000 |
| 3 | HYDERABAD -> BANGALORE | 25.5000 |
| 4 | BANGALORE -> VASAI | 23.0000 |
| 5 | BANGALORE -> KOPPAL | 22.0000 |
| 6 | BANGALORE -> AHMEDABAD | 21.0000 |
| 7 | BANGALORE -> BHUJ | 21.0000 |
| 8 | BANGALORE -> DINDUGAL | 20.0000 |
| 9 | NELLORE -> NELLORE | 17.5000 |
| 10 | BANGALORE -> MANGALORE | 16.8000 |

## 💡 Suggestions

- Review high-cost, high-volume routes such as BANGALORE -> BHIWANDI and BANGALORE -> CHENNAI for cost control.
- Rebalance truck allocation because a small group of trucks is handling the highest trip counts.
- Investigate routes with long transit times, especially HYDERABAD -> KALABURAGI and BANGALORE -> VISAKHAPATNAM.
- Treat route profitability as directional because it is based on a FromCity-ToCity join between GC and GDM.