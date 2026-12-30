# Data Dictionary – Sales & Customer Analytics

## 1. Original Dataset: Online Retail

The original dataset contains 8 columns.

| Column | Description |
|---|---|
| InvoiceNo | Unique invoice number for each transaction. |
| StockCode | Unique product identification code. |
| Description | Name or description of the product. |
| Quantity | Number of units purchased or returned. |
| InvoiceDate | Date and time of the transaction. |
| UnitPrice | Price per unit of the product. |
| CustomerID | Unique identification number of the customer. |
| Country | Country where the customer is located. |

## 2. Additional Columns Created During Cleaning

| Column | Description |
|---|---|
| IsCancelled | Boolean indicator identifying cancelled invoices. |
| Revenue | Calculated transaction value using Quantity × UnitPrice. |

## 3. Cleaned Dataset Files

### sales_cleaned.csv
Contains completed sales transactions after removing exact duplicates, cancelled invoices, non-positive quantities, and non-positive unit prices.

### returns_analysis.csv
Contains non-cancelled transactions with negative quantities, representing returned items.

### customer_analysis.csv
Contains completed sales transactions with a valid CustomerID. Used for customer-level analysis.

### product_analysis.csv
Contains completed sales transactions with a valid product description. Used for product-level analysis.

## 4. Analysis Output Files

| File | Purpose |
|---|---|
| monthly_sales.csv | Monthly revenue, orders, and quantity. |
| top_10_merchandise.csv | Top 10 merchandise products by revenue. |
| country_sales.csv | Country-wise revenue, orders, and quantity. |
| customer_summary.csv | Customer-level purchase summary. |
| rfm_customer_segments.csv | Customer RFM scores and segment classification. |
| customer_segment_summary.csv | Summary of customer segments and their performance. |

## 5. PostgreSQL Tables

### sales_cleaned
Stores the cleaned sales transaction records.

| Column | Description |
|---|---|
| invoiceno | Invoice number |
| stockcode | Product code |
| description | Product description |
| quantity | Transaction quantity |
| invoicedate | Transaction date and time |
| unitprice | Price per unit |
| customerid | Customer identification number |
| country | Customer country |
| iscancelled | Cancellation indicator |
| revenue | Transaction revenue |

### customer_analytics
Stores customer-level analytical results.

| Column | Description |
|---|---|
| customerid | Unique customer ID |
| recency | Days since last purchase |
| frequency | Number of distinct invoices |
| monetary | Total customer revenue |
| first_purchase | Date of first purchase |
| last_purchase | Date of most recent purchase |
| r_score | Recency score |
| f_score | Frequency score |
| m_score | Monetary score |
| rfm_score | Combined RFM score |
| customer_segment | RFM-based customer category |
| customer_status | Inactivity-based customer status |

## 6. Customer Classification

### RFM Segments
- Champions
- Loyal Customers
- At Risk
- Can't Lose Them
- Hibernating
- Needs Attention
- Recent Customers

### Customer Status
| Status | Inactivity Period |
|---|---|
| Active | 0–30 days |
| At Risk | 31–60 days |
| High Risk | 61–90 days |
| Inactive | More than 90 days |

**Note:** These status categories are project-defined inactivity indicators, not confirmed churn labels.