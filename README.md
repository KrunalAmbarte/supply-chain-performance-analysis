# Supply Chain Performance Analysis
### Delivery Risk, Inventory Demand & Profitability Insights

![Python](https://img.shields.io/badge/Python-3.x-blue?logo=python)
![SQLite](https://img.shields.io/badge/SQLite-Database-lightgrey?logo=sqlite)
![PowerBI](https://img.shields.io/badge/Power%20BI-Dashboard-yellow?logo=powerbi)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## Project Overview

An end-to-end supply chain performance analysis on 171,962 orders across 5 global markets, identifying systemic delivery failures, financial loss patterns, and fraud risks using Python, SQLite, and Power BI.

**Key Finding:** 57.3% of all orders are delivered late — a systemic process failure affecting every market and shipping mode uniformly.

---

## Business Questions

- What percentage of orders are delivered late, and which shipping modes are most at risk?
- Which product categories are most and least profitable?
- Are loss-making orders concentrated in specific markets?
- What is the scale of suspected fraud and its financial impact?
- What operational changes can reduce late deliveries and improve margins?

---

## Dataset

| Detail | Value |
|--------|-------|
| Source | [DataCo SMART SUPPLY CHAIN – Kaggle](https://www.kaggle.com/datasets/shashwatwork/dataco-smart-supply-chain-for-big-data-analysis) |
| Raw Records | 180,519 rows × 53 columns |
| Cleaned Records | 171,962 rows × 44 columns |
| Period | January 2015 – September 2017 |
| Markets | LATAM, Europe, Pacific Asia, USCA, Africa |

---

## Key Results

| KPI | Value |
|-----|-------|
| Total Orders | 171,962 |
| Total Revenue | $34.25 Million |
| Total Profit | $3.69 Million |
| Profit Margin | 10.76% |
| Late Delivery Rate | 57.3% |
| Loss Orders | 32,179 (18.7%) |
| Suspected Fraud Orders | 3,877 (2.25%) |
| Avg Shipping Delay | 0.57 days |
| Top Market by Volume | LATAM (51,594 orders) |
| Most Profitable Category | Fishing ($754,713 total profit) |

---

## Key Findings

### Delivery Risk
- **57.3% late delivery rate** across 171,962 orders — systemic, not regional
- All 5 markets show nearly identical late rates (56.8%–57.7%) — confirms a process-level failure
- Second Class shipping has the worst proportional late rate at **79.71%**
- Most late orders (58,000+) are delayed by exactly **1 day** — a scheduling/handoff gap, not a logistics breakdown

### Profitability
- **Fishing** is the top category: $754,713 total profit from 17,308 orders ($43.60 avg profit)
- **Basketball** is the only loss-making category (negative avg profit per order)
- **18.7% of orders (32,179) result in net losses** — uniform across all markets
- High Profit orders (>$200 profit) represent only **0.47%** of total orders

### Fraud & Risk
- **3,877 suspected fraud orders** (2.25% of total)
- Fraud orders have near-average profit ($20.00) — opportunistic, not high-value targeting
- **37,996 PENDING_PAYMENT orders** represent significant unrecovered revenue
- **9,361 ON_HOLD orders** require root cause investigation

---

## Tools & Technologies

| Tool | Usage |
|------|-------|
| Python (Pandas, Matplotlib, Seaborn) | Data cleaning, EDA, feature engineering, visualizations |
| SQLite | Business-layer SQL queries on 171,962 records |
| Power BI | 4-page interactive dashboard with 8 DAX measures |
| Jupyter Notebook | Analysis documentation and code execution |

---

## Project Structure

supply-chain-performance-analysis/
│
├── eda_outputs/                  # EDA chart exports (7 charts)
├── supply_chain_analysis.ipynb   # Full Python analysis notebook
├── supply_chain_cleaned.csv      # Cleaned dataset (171,962 rows)
├── supply_chain_queries.sql      # All 6 SQL queries
├── dashboard.pbix                # Power BI dashboard (4 pages)
├── Supply_Chain_Analysis_Report.pdf  # Full project report
└── README.md

---

## Power BI Dashboard Pages

| Page | Focus |
|------|-------|
| Executive Overview | KPI cards, delivery status, market volume, order status |
| Delivery & Shipping Risk | Late rates by mode and market, delay distribution |
| Product & Category Performance | Top/bottom categories, profit segmentation, customer segments |
| Risk & Fraud Analysis | Fraud orders, loss orders, risk summary table |

---

## Business Recommendations

1. **Audit Second Class shipping** — 79.71% late rate on 33,526 orders is unsustainable
2. **Fix the 1-day delay bottleneck** — 58,000+ orders affected by a single-day scheduling gap
3. **Review Basketball category pricing** — only loss-making category in the dataset
4. **Implement fraud detection layer** — 3,877 suspected fraud orders need automated screening
5. **Resolve PENDING_PAYMENT orders** — 37,996 orders represent significant revenue at risk
6. **Expand Fishing and Camping & Hiking inventory** — highest profit categories with strong volume

---

## Related Projects

- [E-Commerce Customer Behaviour Analysis](https://github.com/KrunalAmbarte/ecommerce-customer-behaviour-analysis)
- [Financial Fraud Detection & Transaction Pattern Analysis](https://github.com/KrunalAmbarte/financial-fraud-detection)

---

## Author

**Krunal Ambarte**  
MBA – Business Research | Data Analyst  
[LinkedIn](https://www.linkedin.com/in/webkrunal) | [GitHub](https://github.com/KrunalAmbarte)
