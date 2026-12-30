# Data Cleaning Methodology

## 1. Dataset Overview

The project uses the UCI Online Retail dataset.

- Original records: 541,909
- Original columns: 8
- Missing CustomerID values: 135,080
- Exact duplicate records: 5,268

## 2. Data Quality Checks

The following checks were performed using Python and Pandas:

- Checked missing values in each column.
- Identified exact duplicate records.
- Examined negative and zero quantities.
- Checked negative and zero unit prices.
- Identified cancelled invoices.
- Checked date and numeric data types.

## 3. Data Cleaning Decisions

| Issue | Action Taken | Reason |
|---|---|---|
| Duplicate records | Removed exact duplicates | Avoid duplicate transaction counting |
| Cancelled invoices | Excluded from completed sales | Avoid including cancelled transactions in normal sales |
| Negative quantities | Separated into returns dataset | Analyze returned items separately |
| Negative unit prices | Excluded from completed sales | Avoid invalid revenue values |
| Zero unit prices | Excluded from completed sales | Avoid non-positive-price transactions |
| Missing CustomerID | Retained for overall sales; excluded from customer analysis | Preserve valid sales information |
| Missing Description | Retained for overall sales; excluded from product-specific analysis | Preserve transaction revenue |

## 4. Cleaning Process

### Step 1: Remove Duplicates
Removed exact duplicate rows from the original dataset.

### Step 2: Identify Cancelled Invoices
Invoices beginning with the letter C were marked as cancelled.

### Step 3: Calculate Revenue
Created a Revenue column:

Revenue = Quantity × UnitPrice

### Step 4: Prepare Completed Sales
Selected records that:
- Were not cancelled.
- Had positive quantities.
- Had positive unit prices.

### Step 5: Prepare Returns Dataset
Separated non-cancelled transactions with negative quantities into a separate returns dataset.

### Step 6: Prepare Customer Dataset
Selected completed sales records with non-missing CustomerID values.

### Step 7: Prepare Product Dataset
Selected completed sales records with non-missing product descriptions.

## 5. Final Dataset Statistics

| Dataset | Records |
|---|---:|
| Original Dataset | 541,909 |
| After Duplicate Removal | 536,641 |
| Completed Sales | 524,878 |
| Returns Analysis | 1,336 |
| Customer Analysis | 392,692 |
| Product Analysis | 524,878 |

## 6. Final Validation

The cleaned sales dataset was validated using Python and PostgreSQL.

| Validation Metric | Result |
|---|---:|
| Total Sales Records | 524,878 |
| Total Revenue | 10,642,110.80 |
| Total Orders | 19,960 |
| Unique Customers | 4,338 |

## 7. Important Notes

- The original dataset was preserved.
- Returns were not mixed with completed sales.
- Missing CustomerID records were not removed from overall sales analysis.
- The product analysis dataset includes transactions with valid descriptions; postage and manual charges were excluded separately from merchandise rankings.
- All cleaning decisions were made to maintain consistency in sales and customer analysis.