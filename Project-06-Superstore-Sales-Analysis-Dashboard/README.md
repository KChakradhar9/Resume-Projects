# Superstore Sales Analysis Dashboard

## Project Overview
Developed an end-to-end Superstore Sales Analysis project using Python and Power BI. Cleaned and transformed raw sales data, generated analytical datasets, and built an interactive dashboard to evaluate sales trends, regional performance, and top-performing products.

## Business Objective
Analyze historical sales data to understand overall business performance, identify sales trends, compare regional performance, and determine the products contributing the most revenue.

## Tools & Technologies
- Python
- Pandas
- NumPy
- Power BI
- Jupyter Notebook

## Project Workflow

### 1. Data Loading & Exploration
- Loaded the original Superstore sales dataset using Pandas.
- Examined column names, data types, and missing values.

### 2. Data Cleaning
- Handled missing values, including records with missing postal codes.
- Converted Order Date into the appropriate datetime format.
- Ensured the Sales column was in numeric format.

### 3. Data Aggregation Using Python
Created three analytical datasets:

- **Monthly Sales:** Aggregated sales by month and year to analyze sales trends.
- **Regional Sales:** Calculated total sales across different regions.
- **Top 10 Products:** Identified the ten products with the highest sales.

Exported the aggregated datasets into CSV files for Power BI reporting.

### 4. Power BI Dashboard
Developed an interactive dashboard featuring:

- **Total Sales KPI:** Displays overall sales of approximately 2.26M.
- **Monthly Sales Trend:** Visualizes sales performance over time.
- **Sales by Region:** Compares performance across West, East, Central, and South regions.
- **Top 10 Products:** Highlights the highest revenue-generating products.

## Key Business Insights
- West and East were the top-performing regions by sales.
- The South region recorded comparatively lower sales.
- Monthly sales trends helped identify performance fluctuations and seasonal patterns.
- Top-product analysis highlighted products contributing significantly to overall sales.

## Business Value
The project converts raw sales data into structured business insights, helping stakeholders monitor performance, compare regional sales, identify revenue-driving products, and support data-driven decisions.

## Project Files
- `sales_dashboard.ipynb` – Python notebook for data cleaning and aggregation.
- `Superstore_Sales_Dashboard.pbix` – Interactive Power BI dashboard.
- `train.csv` – Original dataset.
- `monthly_sales_clean.csv` – Monthly sales summary.
- `regional_sales_clean.csv` – Regional sales summary.
- `top_products_clean.csv` – Top 10 products summary.
- `Project_06_Documentation.txt` – Detailed project documentation.
