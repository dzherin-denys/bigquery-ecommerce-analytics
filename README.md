# 📊 E-Commerce Sales Analytics Dashboard

### BigQuery • SQL • Power BI • DAX

An end-to-end business intelligence project built with Google BigQuery, SQL, DAX, and Power BI.

The project demonstrates a complete analytics workflow, from raw transactional data stored in Google BigQuery to interactive Power BI dashboards that support business decision-making.

![BigQuery](https://img.shields.io/badge/Google_BigQuery-4285F4?style=for-the-badge&logo=googlebigquery&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-336791?style=for-the-badge&logo=postgresql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![DAX](https://img.shields.io/badge/DAX-0078D4?style=for-the-badge)

---

## 📌 Project Overview

This project demonstrates an end-to-end Business Intelligence workflow using the public **Google BigQuery theLook eCommerce** dataset.

The solution includes:

- Data quality assessment using SQL
- Data cleaning and transformation
- Analytical data modeling
- KPI calculation using DAX
- Interactive Power BI dashboards
- Business insights and performance analysis

The final solution enables business users to monitor sales performance, customer behavior, product performance, profitability, and overall business trends through interactive dashboards.

---

## 📊 Dashboard Preview

The Power BI report consists of five interactive dashboard pages that provide a comprehensive view of business performance from executive, sales, customer, and product perspectives.

### Executive Overview

The Executive Overview summarizes the most important business KPIs and provides a quick snapshot of overall company performance.

- Revenue, profit, orders, and customers
- Monthly revenue trend
- Sales by category
- Regional performance
- Profitability overview

![Executive Overview](images/01-executive-overview.png)

---

### Sales Analysis

The Sales Analysis page focuses on revenue trends, order performance, and profitability over time. It helps identify seasonal patterns, sales growth, and the contribution of different product categories.

- Revenue and profit trends
- Monthly and yearly sales analysis
- Category performance
- Top-selling products
- Order volume analysis

![Sales Analysis](images/02-sales-analysis.png)

---

### Customer Analysis

The Customer Analysis page provides insights into customer acquisition, purchasing behavior, and lifetime value. It helps understand customer segments and overall business growth.

- Customer growth
- Repeat vs. new customers
- Average order value
- Customer lifetime value
- Customer purchasing behavior

![Customer Analysis](images/03-customer-analysis.png)

---

### Product Performance

This page evaluates product profitability and sales performance across different categories. It highlights top-performing and underperforming products.

- Product revenue
- Product profitability
- Best-selling products
- Category comparison
- Sales contribution

![Product Performance](images/04-product-performance.png)

---

### Business Insights

The Business Insights page summarizes key business findings and provides strategic recommendations based on sales performance, customer behavior, and product profitability.

- Revenue and profit overview
- Customer insights
- Product insights
- Business KPIs
- Executive recommendations

![Business Insights](images/05-business-insights.png)

---

## 🗂 Data Model

The analytical model follows a star schema design, optimized for reporting performance and simplified business analysis.

The model consists of one central fact table connected to multiple dimension tables, providing efficient filtering and aggregation across different business perspectives.

### Model Highlights

- Star schema architecture
- Fact and dimension table relationships
- Optimized for Power BI performance
- One-to-many relationships
- Clean and scalable data model

![Data Model](images/06-data-model.png)

---

## ⚙️ SQL Workflow

The SQL layer prepares raw transactional data for reporting and business analysis. The workflow is divided into three stages, covering data quality assessment, data transformation, and analytical reporting.

### 1. Data Quality Assessment

The first stage validates the raw dataset by identifying missing values, duplicate records, inconsistent data types, and other data quality issues.

- Data validation
- Duplicate detection
- Missing value analysis
- Data consistency checks

### 2. Data Cleaning & Transformation

The second stage cleans and transforms the raw data into an analytics-ready dataset suitable for Power BI.

- Data cleansing
- Standardized data types
- Derived columns
- Business-ready tables

### 3. Business Analysis

The final stage generates analytical SQL queries used to validate KPIs and support business reporting.

- Revenue analysis
- Customer analysis
- Product performance
- Profitability analysis
- Business KPIs

**SQL Scripts**

```text
sql/
├── 01_Data_Quality_Assessment.sql
├── 02_Clean_Layer.sql
└── 03_Business_Analysis.sql
```

---

## 📈 DAX Measures

The Power BI report uses DAX measures to calculate business KPIs and support interactive analysis across all dashboard pages.

The measures are organized in a dedicated documentation file and include calculations for revenue, profitability, customer metrics, and sales performance.

### Key Measures

- Total revenue
- Total profit
- Total orders
- Total customers
- Average order value
- Profit margin
- Year-over-year growth
- Customer lifetime value

**DAX Documentation**

```text
dax/
└── Measures.md
```

---

## 📂 Repository Structure

```text
bigquery-ecommerce-analytics/
│
├── README.md
├── data/
│   └── data_source.md
├── dax/
│   └── Measures.md
├── documentation/
│   ├── Ecommerce_Analytics.pdf
│   └── Technical_Documentation.xlsx
├── images/
│   ├── 01-executive-overview.png
│   ├── 02-sales-analysis.png
│   ├── 03-customer-analysis.png
│   ├── 04-product-performance.png
│   ├── 05-business-insights.png
│   └── 06-data-model.png
├── power-bi/
│   └── Ecommerce_Analytics.pbix
└── sql/
    ├── 01_Data_Quality_Assessment.sql
    ├── 02_Clean_Layer.sql
    └── 03_Business_Analysis.sql
```

---

## 📦 Dataset

This project uses the public **Google BigQuery theLook eCommerce** dataset, which contains transactional data for a fictional online retail business.

The dataset includes information about:

- Orders
- Products
- Customers
- Inventory
- Distribution centers
- Events

The data is stored in Google BigQuery and serves as the foundation for the SQL transformations and Power BI dashboards.

**Source:** Google BigQuery Public Dataset (theLook eCommerce)

---

## 🚀 How to Use

1. Clone this repository.
2. Open `power-bi/Ecommerce_Analytics.pbix` in Microsoft Power BI Desktop.
3. Review the SQL scripts in the `sql` folder.
4. Explore the documented DAX measures in the `dax` folder.
5. Explore the project documentation in the `documentation` folder.
