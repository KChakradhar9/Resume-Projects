# Retail Sales Dashboard & MIS Report Pack

## Project Overview
Developed an Excel-based Retail Sales Management Information System (MIS) to analyze two years of synthetic retail transaction data, monitor sales performance, evaluate product and regional contributions, and generate management reporting metrics.

The project demonstrates an end-to-end Excel reporting workflow involving data cleaning, master-data integration, KPI calculations, PivotTable analysis, dashboard development, and data reconciliation.

**Reporting Period:** January 2024 – December 2025  
**Tools:** Microsoft Excel, Power Query, PivotTables, Excel Formulas, Charts  
**Dataset:** Synthetic retail sales dataset created for analytical practice.

## Dataset Overview
The project uses five related datasets:

| Dataset | Records |
|---|---:|
| Sales Transactions | 100,120 |
| Product Master | 500 |
| Customer Master | 10,000 |
| Store Master | 50 |
| Employee Master | 200 |

- Raw transaction records: 100,120
- Cleaned reporting records: 99,900

## Methodology

### 1. Data Preparation
- Imported sales transactions and four master datasets.
- Removed duplicate transaction records.
- Handled missing and invalid values.
- Standardized text fields and corrected data types.
- Integrated product, customer, store, and employee master data.
- Created reporting fields for monthly analysis, estimated gross profit, and profit margin.

### 2. Data Analysis
- Calculated sales, completed orders, units sold, average order value, discounts, and estimated gross profit.
- Used PivotTables to analyze monthly sales, product categories, regions, stores, products, and payment methods.
- Identified top-performing categories and regional contributions.

### 3. Dashboard & Validation
- Developed a management dashboard with KPI summaries and charts.
- Created independent KPI reconciliation checks.
- Successfully validated all six headline KPIs against recalculated transaction-level results.

## Key Business Metrics

| KPI | Result |
|---|---:|
| Total Net Sales | 250,728,014.83 |
| Completed Orders | 84,983 |
| Units Sold | 339,251 |
| Average Order Value | 29,503.31 |
| Total Discount | 20,901,858.65 |
| Estimated Gross Profit | 72,361,947.02 |
| Estimated Profit Margin | 28.86% |

*Values are expressed in the dataset's unspecified fictional currency units, not INR or USD.*

## Key Business Insights
- Electronics was the largest sales category, contributing approximately 40% of total sales.
- Sports contributed approximately 16% of sales.
- Grocery and Home & Kitchen each contributed approximately 15%.
- Fashion accounted for approximately 14%.
- The North region recorded the highest sales among the five regions.
- Monthly sales remained relatively consistent across the two-year reporting period.
- Payment performance was analyzed across six payment methods.

## KPI Definitions
- **Net Sales:** Gross Sales minus Discount Amount.
- **Average Order Value:** Completed Net Sales divided by Completed Orders.
- **Estimated Gross Profit:** Net Sales minus estimated product cost of units sold.
- **Estimated Profit Margin:** Estimated Gross Profit divided by Net Sales.

Estimated gross profit is an analytical estimate based on synthetic product cost data, not audited accounting profit.

## Project Files
- `Project 02 – Retail Sales Dashboard.txt` – Detailed project documentation.
- `Project 02 Final Summary.txt` – Short project summary.

## Project Outcome
Built an Excel-based MIS reporting solution that transforms raw transaction and master data into structured management information. The workbook supports sales monitoring, category and regional comparisons, product analysis, and KPI reconciliation.

**Note:** This project uses synthetic data and represents a simulated retail business scenario. Results should not be interpreted as actual company performance.

## Dashboard Workbook

The original Excel dashboard workbook (`Retail_Sales_MIS.xlsx`) is not included in this repository because its file size (42.7 MB) exceeds GitHub's regular file upload limit.

The workbook contains the interactive Excel MIS dashboard, PivotTables, KPI reports, and validation checks. The project documentation and summary are available in this repository.
