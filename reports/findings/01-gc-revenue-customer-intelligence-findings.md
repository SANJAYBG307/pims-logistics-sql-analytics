# Project 1 Findings Summary

## 📊 KPI Dashboard

| KPI | Value |
|---|---:|
| Total Revenue | 2,170,895 |
| Total Number of Consignments | 250 |
| Total Customers (Consignor) | 89 |
| Average Freight per Consignment | 8,683.58 |

### 💳 Credit vs Cash Ratio (Payment Type)

| Payment Type | Consignments | Revenue |
|---|---:|---:|
| FOC | 1 | 0 |
| PAID | 8 | 26,125 |
| TBB | 125 | 1,564,901 |
| TO PAY | 116 | 579,869 |

## ❓ Business Questions and Answers

### 1. Total Revenue Generated

| Metric | Value |
|---|---:|
| Total Revenue | 2,170,895 |

### 2. Revenue by Customer (Top Customers)

| Rank | Customer | Revenue |
|---:|---|---:|
| 1 | SUDARSHAN CHEMPRO P LTD | 690,353 |
| 2 | INFINITI RETAIL LIMITED-HYD | 539,460 |
| 3 | SUDARSHAN PINE PRODUCTS PVT LTD-BNG | 265,437 |
| 4 | M S METALS STEELS PRIVATE LIMITED-BNG | 100,965 |
| 5 | METAL STORAGE SYSTEMS PVT LTD-BNG | 46,000 |
| 6 | MUNDRA ENTERPRISES | 44,575 |
| 7 | AMY ENTERPRISES-BNG | 30,000 |
| 8 | MAX CHEM PHARMA | 28,745 |
| 9 | KALAPURNA IMPEX | 26,990 |
| 10 | JINDAL ALUMINIUM LTD | 24,000 |

Note: Full ranked customer output includes 89 customers from the SQL result.

### 3. Number of Bookings per Route (Demand)

| Rank | Route | Bookings |
|---:|---|---:|
| 1 | BANGALORE -> BHIWANDI | 98 |
| 2 | HYDERABAD -> VIJAYAWADA | 67 |
| 3 | BANGALORE -> CHENNAI | 31 |
| 4 | BANGALORE -> DAMAN | 26 |
| 5 | HYDERABAD -> NANDED | 9 |
| 6 | BANGALORE -> MUMBAI | 8 |
| 7 | BANGALORE -> HYDERABAD | 3 |
| 8 | SAKINAKA -> BANGALORE | 1 |
| 9 | VASHI -> BANGALORE | 1 |
| 10 | NELLORE -> NELLORE | 1 |
| 11 | BANGALORE -> TARAPUR | 1 |
| 12 | BANGALORE -> KOLHAPUR | 1 |
| 13 | BANGALORE -> PUNE | 1 |
| 14 | HYDERABAD -> NAGPUR | 1 |
| 15 | ANANTAPUR -> BANGALORE | 1 |

### 4. Delivery Success Rate

| Metric | Value |
|---|---:|
| Total Bookings | 250 |
| Delivered Count (loaded = 'Y') | 3 |
| Delivery Percentage | 1.20% |

### 5. Revenue Split by Payment Terms (Cash vs Credit)

| Payment Type | Revenue |
|---|---:|
| FOC | 0 |
| PAID | 26,125 |
| TBB | 1,564,901 |
| TO PAY | 579,869 |

## 💡 Suggestions

- Reduce dependency on credit-based billing by tightening payment follow-up for TBB and TO PAY customers.
- Review delivery status capture in GC because only 3 bookings are marked loaded = 'Y', which is too low for reliable SLA reporting.
- Focus sales and retention efforts on top revenue customers and top booking routes, as they drive most of the business.
- Validate route and payment field maintenance before publishing performance dashboards.