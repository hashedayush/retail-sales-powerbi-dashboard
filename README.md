# Retail Sales Performance Dashboard

An interactive 3-page Power BI dashboard analyzing retail sales data, built on top of a MySQL database. The project covers the full analyst pipeline: raw data → SQL database → cleaning → DAX measures → interactive visualization.

## 📊 Overview

This dashboard analyzes ₹22.9L+ in retail sales across 4 regions, 3 product categories, and 17 sub-categories, using the **Sample Superstore Dataset**.

**Tools used:** MySQL, Power BI (Power Query, DAX), SQL

## 🗂️ Pages

### 1. Sales Overview
High-level KPIs and breakdowns to answer "how is the business doing overall."
- KPI cards: Total Sales, Total Profit, Profit Margin %, Total Orders
- Sales by Category
- Sales by Region
- Sales by Segment (Consumer / Corporate / Home Office)

### 2. Region Deep Dive
Interactive drill-down page — select a region to filter every visual on the page.
- Button slicer for Region selection
- Gauge visuals for Orders, Sales, Profit, and Profit Margin %
- Category / Sub-Category breakdown table (with conditional red formatting for negative profit)
- Sales by State bar chart
- **Drillthrough enabled**: right-click any region bar on Page 1 → jump straight to this page, pre-filtered

### 3. Category & Product Insights
The analytical core of the dashboard.
- Profit by Sub-Category (negative-profit bars highlighted in red)
- Quantity by Sub-Category
- Discount vs. Profit scatter plot — shows the relationship between discounting and profitability
- Profit Margin % ranking table

## 🔑 Key Insight

Sub-categories with discounts above ~25% (notably **Tables** and **Bookcases**) consistently show negative profit margins, despite reasonable sales volume — indicating discounting strategy is eroding margins on specific product lines rather than driving profitable volume.

## 🛠️ How it was built

1. Downloaded the Sample Superstore dataset (CSV) from Kaggle
2. Loaded raw data into MySQL using the Table Data Import Wizard (`sql/create_and_load.sql`)
3. Connected Power BI to MySQL and cleaned/transformed data in Power Query
4. Built DAX measures for Total Sales, Total Profit, Profit Margin %, Average Discount, and Total Orders (`dax/measures.dax`)
5. Designed 3 interconnected report pages with consistent theming, KPI cards, and drillthrough navigation

## 📁 Repo structure

```
├── dashboard.pbix              # Power BI file
├── sql/
│   └── create_and_load.sql     # Table creation + import queries
│   └── analysis_queries.sql    # Aggregation queries used to validate the data
├── dax/
│   └── measures.dax            # All DAX measures used in the report
├── screenshots/
│   ├── page1_sales_overview.png
│   ├── page2_region_deep_dive.png
│   └── page3_product_insights.png
└── README.md
```

## 📈 Dataset

[Sample Superstore Dataset](https://www.kaggle.com/datasets/bravehart101/sample-supermarket-dataset) — Kaggle

## 🚀 Future improvements

- Add time-based trend analysis if a dated version of the dataset is used
- Add a customer-level view (repeat purchase behavior, customer lifetime value)
- Publish to Power BI Service for a live, shareable link
