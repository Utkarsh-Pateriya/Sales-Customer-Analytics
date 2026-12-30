# Sales & Customer Analytics Dashboard

## Author
**Utkarsh Pateriya**
MCA Student | Aspiring Data Analyst

## Project Overview
This project focuses on analyzing online retail sales and customer purchasing behaviour using Python, SQL, Excel, and Power BI. The goal is to identify sales trends, understand customer segments, and present meaningful business insights through an interactive dashboard.

## Dataset
- **Source:** [UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Original records:** 541,909
- **Original columns:** 8
- **Date range:** December 2010 – December 2011

## Tools & Technologies
- **Python:** Pandas, NumPy, Matplotlib, Seaborn
- **Database:** PostgreSQL
- **Query Language:** SQL
- **Visualization:** Power BI
- **Other:** Excel, Google Colab

## Project Workflow

1. **Data Inspection:** Examined the dataset, column types, missing values, duplicates, and unusual records.
2. **Data Cleaning:** Removed duplicate records, identified cancelled invoices, separated returns, and prepared datasets for sales and customer analysis.
3. **Exploratory Data Analysis:** Analyzed monthly sales, country-wise performance, top-selling products, and customer purchasing patterns.
4. **SQL Analysis:** Used PostgreSQL to perform business queries, customer segmentation, and RFM analysis.
5. **Dashboard Development:** Created an interactive Power BI dashboard to present sales and customer insights.

## Dashboard Pages

### 1. Sales Overview
- Total Revenue
- Total Orders
- Total Customers
- Total Quantity
- Average Order Value
- Monthly Revenue Trend
- Country-wise Sales
- Top 10 Products

### 2. Customer Analysis
- Customer Segment Distribution
- Customer Status Distribution
- Top 10 Customers by Revenue
- Interactive customer segment and status filters

## Key Findings

- Total revenue: **10.64 million**
- Total orders: **19,960**
- Unique identified customers: **4,338**
- Average Order Value: **533.17**
- November 2011 recorded the highest monthly revenue.
- The United Kingdom contributed the largest share of revenue.
- RFM analysis identified Champions as the largest customer segment.
- Customer inactivity was used to identify potential churn-risk groups.

## Important Analytical Notes

- Customers without a CustomerID were retained for overall sales analysis but excluded from customer-level analysis.
- Cancelled invoices and returns were handled separately from completed sales.
- The dataset does not contain an explicit churn label. Customer inactivity is therefore treated as an indicator of potential churn risk, not confirmed churn.
- The dataset does not contain product cost information, so this project analyzes revenue rather than profit.

## Project Structure

```text
Sales_Customer_Analytics/
├── Dataset/
├── Python/
├── SQL/
├── PowerBI/
├── Documentation/
└── README.md
```
## Dashboard Preview
## Dashboard Preview

### Sales Overview
![Sales Overview Dashboard](Documentation/Screenshots/Sales%20%26%20Customer%20Analytics.png)

### Customer Analysis
![Customer Analysis Dashboard](Documentation/Screenshots/Customer%20Analysis%20Dashboard.png)
