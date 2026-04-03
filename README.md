# PIMS GC GDM THP Projects

This repository contains analytical projects for PIMS data across GC, GDM, and THP tables.

## Project Structure

- `analysis/`: Contains SQL scripts for data analysis.
  - `sql_GPT/`: Concise KPI queries generated for quick insights.
  - `sql_Verbose/`: Detailed analytical queries for in-depth analysis.
- `reports/`: Findings and summaries from the analyses.
  - `project_1_findings_summary.md`: Detailed findings for Project 1 (Revenue & Customer Intelligence).
  - `project_2_findings_summary.md`: Detailed findings for Project 2 (Operations & Profitability).
  - `project_3_findings_summary.md`: Detailed findings for Project 3 (Vendor & Cash Flow).
  - `project_1_gpt_findings_summary.md`: GPT-based findings for Project 1.
  - `project_2_gpt_findings_summary.md`: GPT-based findings for Project 2.
  - `project_3_gpt_findings_summary.md`: GPT-based findings for Project 3.
- `documentation/`: Project descriptions and objectives.
  - `Project_1_Des.md`: Description for Project 1.
  - `Project_2_Des.md`: Description for Project 2.
  - `Project_3_Des.md`: Description for Project 3.

## Database

- Database: `pims_dummy`
- Tables: `gc`, `gdm`, `thp`
- Connection: MySQL, user: root, password: Sanjay@123

## How to Run

1. Ensure MySQL is running and `pims_dummy` database is available.
2. Execute SQL scripts in `analysis/` using MySQL client.
3. Review findings in `reports/`.

## Projects Overview

1. **Project 1: Revenue & Customer Intelligence (GC)** - Analyze revenue, customers, routes, and payment risks.
2. **Project 2: Operations & Profitability Optimization (GDM)** - Evaluate costs, efficiency, and profitability.
3. **Project 3: Vendor & Cash Flow Management (THP)** - Manage vendor payments and financial flows.