# Construction CapEx & Earned Value Controlling (SQL Server & Power BI)

![Dashboard Preview](dashboard_preview.png)

## 📌 Project Overview
End-to-end **Project Cost Controlling** and **Earned Value Management (EVM)** analytics solution designed for multi-project construction portfolios in Germany. 

The system bridges field quantity surveying (physical progress measurements) with financial accounting to detect unit cost overruns, monitor the **Cost Performance Index (CPI)**, and forecast final project costs via **Estimate at Completion (EAC)** at mid-project cutoff (`2025-06-30`).

## 🛠️ Tech Stack & Relational Architecture
* **SQL Server (T-SQL):** Designed a normalized relational schema (`dim_projects`, `fact_budget_boq`, and `fact_site_measurements`) with primary/foreign key constraints (`PRIMARY KEY`, `FOREIGN KEY`). Built analytical queries using multi-table `JOIN`s and Common Table Expressions (`CTE`) to prevent fan-out aggregation errors.
* **Power BI & DAX:** Modeled a 1-to-many star/snowflake relationship directly in Power BI and engineered dynamic EVM measures (`SUMX`, `CALCULATE`, `DIVIDE`) for **Approved Budget**, **Earned Value (EV)**, **Actual Cost (AC)**, **Cost Variance (CV)**, **CPI**, and **EAC Forecast**.

## 💡 Key Analytical Findings
1. **Unit Cost Overruns in MEP & Structural Steel:** BOQ-level variance analysis isolated critical budget deviations in *Precision Cooling & HVAC* (`Mainzer Data Center`, **-€435k** variance; unit cost jumped from €1,450/kW to €1,785/kW) and *Heavy Structural Steel* (`Isar Logistics Center`, **-€420k** variance; €2,400/ton vs. €2,960/ton).
2. **Portfolio CPI & EAC Risk:** Projects falling below the `1.00` CPI threshold (*Isar Logistics Center* at **0.88** and *Spree Tech Hub Office* at **0.91**) project significant final budget overruns (`EAC`) unless procurement rates are renegotiated for remaining work packages.
3. **Benchmark Cost Efficiency:** *Prenzlauer Residential Quarter* maintained a healthy **1.02 CPI**, demonstrating effective unit cost control across structural concrete and earthworks.
