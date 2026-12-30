# Sales & Customer Analytics Dashboard – Project Report

## 1. Introduction

The Sales & Customer Analytics Dashboard project analyzes online retail transaction data to understand business performance and customer purchasing behaviour.

The project uses Python for data cleaning and exploratory data analysis, PostgreSQL for SQL-based analysis, and Power BI for interactive visualization.

## 2. Problem Statement

Retail businesses generate large amounts of transaction data. Without proper analysis, it can be difficult to identify sales trends, understand customer behaviour, recognize valuable customers, and identify customers who may be becoming inactive.

This project aims to convert raw retail transaction data into meaningful business insights.

## 3. Project Objectives

- Clean and prepare the raw retail dataset.
- Analyze monthly sales performance.
- Identify top-performing products and countries.
- Analyze customer purchasing behaviour.
- Perform RFM-based customer segmentation.
- Identify potential customer churn-risk groups using inactivity.
- Develop an interactive Power BI dashboard.

## 4. Dataset Description

**Dataset:** Online Retail

**Source:** UCI Machine Learning Repository

**Original records:** 541,909

**Original columns:** 8

**Period:** December 2010 to December 2011

The dataset contains transaction information, including invoice number, product details, quantity, invoice date, unit price, customer ID, and country.

## 5. Technologies Used

| Technology | Purpose |
|---|---|
| Python | Data cleaning and EDA |
| Pandas | Data manipulation |
| NumPy | Numerical operations |
| Matplotlib & Seaborn | Data visualization |
| PostgreSQL | Data storage and SQL analysis |
| SQL | Business queries and customer analysis |
| Power BI | Interactive dashboard |
| Excel | Dataset inspection |

## 6. Methodology

### Phase 1: Data Inspection
- Examined dataset structure and data types.
- Identified missing values and duplicate records.
- Checked cancelled invoices, negative quantities, and invalid prices.

### Phase 2: Data Cleaning
- Removed exact duplicate records.
- Identified cancelled invoices.
- Separated non-cancelled negative-quantity transactions as returns.
- Excluded non-positive unit prices from completed sales analysis.
- Retained records with missing CustomerID for overall sales analysis.
- Prepared separate datasets for sales, returns, customers, and products.

### Phase 3: Exploratory Data Analysis
Performed:
- Monthly sales analysis.
- Country-wise sales analysis.
- Top 10 merchandise product analysis.
- Customer purchase summary.
- Repeat versus one-time customer analysis.
- RFM customer segmentation.
- Customer inactivity analysis.

### Phase 4: SQL Analysis
Imported cleaned sales data into PostgreSQL and performed queries for:
- Revenue and order calculations.
- Monthly and country-wise performance.
- Top customers and products.
- Repeat customer analysis.
- Customer inactivity classification.
- RFM scoring and customer segmentation.

### Phase 5: Power BI Dashboard
Developed two interactive pages:

**Sales Overview**
- Revenue, orders, customers, quantity, and average order value.
- Monthly revenue trend.
- Country-wise sales.
- Top 10 products.
- Country and date filters.

**Customer Analysis**
- Customer segment distribution.
- Customer status distribution.
- Top 10 customers by revenue.
- Customer segment and status filters.

## 7. Key Results

| Metric | Result |
|---|---:|
| Total Revenue | 10,642,110.80 |
| Total Orders | 19,960 |
| Unique Customers | 4,338 |
| Average Order Value | 533.17 |
| Repeat Customers | 2,845 |
| One-time Customers | 1,493 |

### Key Insights
- November 2011 recorded the highest monthly revenue.
- The United Kingdom generated the highest revenue.
- Champions formed the largest RFM customer segment.
- Customer inactivity analysis identified groups requiring potential retention attention.

## 8. Limitations

- The dataset does not contain an explicit customer churn label.
- Inactivity-based classification indicates potential churn risk, not confirmed churn.
- Product cost information is unavailable, so profitability cannot be calculated.
- The dataset covers a limited historical period.

## 9. Conclusion

The project demonstrates how Python, SQL, and Power BI can be used together to transform raw retail transaction data into useful business insights.

The interactive dashboard provides an overview of sales performance and customer behaviour, supporting data-driven business analysis.

## 10. Future Scope

- Add more recent retail transaction data.
- Develop predictive customer churn models.
- Include product cost data for profitability analysis.
- Explore sales forecasting.
- Improve customer retention recommendations.