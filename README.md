🏭 MANUFACTURING ANALYTICS DASHBOARD

An end-to-end manufacturing analytics project analyzing production efficiency, defect rates, waste metrics, and KPIs using Excel, Power BI, Tableau, and SQL.


📌 Project Overview :

This project simulates a real-world manufacturing analytics use case where raw production data is cleaned, modeled, and visualized across multiple BI tools to derive actionable insights.
The goal is to monitor key manufacturing KPIs, identify bottlenecks, reduce waste, and improve overall production efficiency.

🛠️ Tools & Technologies :

ToolPurposeExcelData cleaning,
KPI Dashboard,
PivotTables,
trend chartsPower BIInteractive dashboards, 
DAX measures,
data modelingTableauVisual analytics,
calculated fields,
KPI visualizationsSQLData extraction, 
aggregation,
KPI queries,
Power Query,
Data transformation,
ETL pipeline,
DAXCustom measures
and calculated columns in Power BI

📂 Repository Structure :

manufacturing-analytics/
│
├── README.md
│
├── dataset/
│   └── manufacturing_data.csv          # Raw dataset used across all modules
│
├── excel/
│   └── Manufacturing_KPI_Dashboard.xlsx  # Excel dashboard with PivotTables & charts
│
├── powerbi/
│   └── Manufacturing_Dashboard.pbix    # Power BI report file
│
├── tableau/
│   └── Manufacturing_Visuals.twbx      # Tableau packaged workbook
│
├── sql/
│   └── manufacturing_queries.sql       # All SQL queries used in the project
│
└── screenshots/
    ├── excel_dashboard.png
    ├── powerbi_dashboard.png
    ├── tableau_dashboard.png
    └── sql_output.png

📊 Module 1 — Excel Dashboard :
Skills used: PivotTables, Power Query, Calculated Columns, Multi-line Trend Charts, Slicers
Key Features:

KPI cards for Total Production, Defect Rate, Wasted Quantity, and Efficiency %
Multi-line trend chart comparing planned vs actual production over time
PivotTable-based breakdown by product category, shift, and machine
Interactive slicers for dynamic filtering by month and department
Derived metrics using calculated columns (e.g., Wasted Quantity = Produced - Good Units)

📸 Screenshot

<img width="1379" height="694" alt="Screenshot 2026-04-30 170441" src="https://github.com/user-attachments/assets/9308484e-0c1a-496b-ae53-4c806c44210b" />



📊 Module 2 — Power BI Dashboard :
Skills used: Power Query, DAX, Data Modeling, Relationships, Interactive Visuals
Key Features:

Data transformed and cleaned using Power Query (ETL pipeline)
Custom DAX measures for:

Defect Rate % = DIVIDE([Defective Units], [Total Produced], 0)
OEE (Overall Equipment Effectiveness)
Waste % by Category


Star schema data model with fact and dimension tables
Drill-through functionality for machine-level and shift-level analysis
Dynamic slicers for date range, product line, and plant location

📸 Screenshot

<img width="1403" height="788" alt="Screenshot 2026-04-19 195458" src="https://github.com/user-attachments/assets/f6a8c3fe-ef13-47e4-9665-6c0d97fe56ee" />




📊 Module 3 — Tableau Dashboard :
Skills used: Calculated Fields, Joins, KPI Visualizations, Filters, Trend Lines
Key Features:

KPI visualizations for Profit Margin, Return Rate, and Production Efficiency
Calculated fields for custom metrics (e.g., Defect Rate, Efficiency %)
Trend lines and reference lines for target benchmarking
Interactive filters for dynamic exploration by time period and category
Color-coded heatmaps for defect distribution across machines

📸 Screenshot

<img width="1650" height="828" alt="Screenshot 2026-04-30 175445" src="https://github.com/user-attachments/assets/a231e870-a5a7-44b1-b53d-292f4119cedb" />



📊 Module 4 — SQL Queries :
Skills used: Aggregations, GROUP BY, HAVING, CASE WHEN, Subqueries, ORDER BY
Key Queries Covered:
sql-- Total production and defect rate by product category
SELECT 
    product_category,
    SUM(units_produced) AS total_produced,
    SUM(defective_units) AS total_defects,
    ROUND(SUM(defective_units) * 100.0 / SUM(units_produced), 2) AS defect_rate_pct
FROM manufacturing_data
GROUP BY product_category
ORDER BY defect_rate_pct DESC;
sql-- Machines with defect rate above 10%
SELECT 
    machine_id,
    SUM(units_produced) AS total_produced,
    SUM(defective_units) AS total_defects,
    ROUND(SUM(defective_units) * 100.0 / SUM(units_produced), 2) AS defect_rate_pct
FROM manufacturing_data
GROUP BY machine_id
HAVING ROUND(SUM(defective_units) * 100.0 / SUM(units_produced), 2) > 10
ORDER BY defect_rate_pct DESC;
sql-- Monthly production trend
SELECT 
    MONTH(production_date) AS month,
    SUM(units_produced) AS total_produced,
    SUM(good_units) AS good_units,
    SUM(wasted_units) AS total_waste
FROM manufacturing_data
GROUP BY MONTH(production_date)
ORDER BY month;

📸 Screenshot

<img width="1088" height="910" alt="Screenshot 2026-04-30 175650" src="https://github.com/user-attachments/assets/3b2cc627-0882-40a8-a904-a29318bcade7" />
<img width="1466" height="861" alt="Screenshot 2026-04-30 175705" src="https://github.com/user-attachments/assets/efe67d8d-486f-4fe2-b814-efca1b24c06f" />




📈 Key Insights Derived :

Identified top 3 machines contributing to 80% of total defects (Pareto analysis)
Shift B consistently showed 12% lower efficiency than Shift A across all months
Wasted quantity peaked in Q2 — correlated with raw material quality issues
Power BI DAX measures revealed OEE dropped below 65% in 2 out of 6 product lines
SQL queries flagged 4 machines with defect rates exceeding the 10% threshold


🎯 Skills Demonstrated :

✅ Data Cleaning & Transformation (Power Query, Excel)
✅ KPI Dashboard Design (Excel, Power BI, Tableau)
✅ DAX Measures & Calculated Columns (Power BI)
✅ SQL Querying & Aggregation
✅ Data Storytelling & Visual Communication
✅ Manufacturing Domain Knowledge (OEE, Defect Rate, Waste Analysis)


👩‍💻 Author
Chandhana
B.Tech CSE (AI & ML) | Data Analytics Intern @ AI Variant
📧 arungolamchandhana@gmail.com
🔗 https://www.linkedin.com/in/warunq01am-ehandhana-71007a2bb/
🌐 https://www.naukri.com/mnjuser/profile?id=&altresid
