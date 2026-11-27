# Retail Sales & Inventory Analysis

End-to-end analysis of retail sales and inventory data using **Excel, Power Query, MySQL, and Power BI** to evaluate product performance, stock levels, and sales trends across stores and regions.

## Dashboard

![Dashboard](07_Screenshots/dashboard.jpeg)

## Dataset

- **Source:** Kaggle, *Retail Store Inventory Forecasting Dataset* (synthetic data)
- **Size:** 73,100 rows, 15 columns
- **Coverage:** 5 stores, 20 products, 4 regions, 5 categories, 2022-01-01 to 2024-01-01
- **Quality check:** no missing values and no duplicate rows

## Tools

- **Excel:** revenue calculation, PivotTable, and category revenue chart
- **Power Query (Power BI):** data loading and data type validation
- **MySQL 8.0:** database, table creation, data import, analysis queries
- **Power BI:** KPIs, visuals, slicers, and dashboard design

## Business Questions

1. Which categories, stores, and regions generate the most revenue?
2. How do monthly sales trend over time?
3. Which products are fast-moving and slow-moving?
4. Where is inventory too low (stockout risk) or too high (overstock)?
5. Do discounts increase units sold?

## Key Metrics

| Metric | Value |
|---|---|
| Total Revenue | 550.23M |
| Total Units Sold | 9.98M |
| Average Inventory Level | 274.47 |
| Low-Stock Records (inventory < 100) | 8,036 |
| Overstock Records (inventory > 400) | 16,147 |

Revenue = Units Sold x Price. The total matches across Excel, SQL, and Power BI.

## Key Findings

- **Category:** Furniture has the highest revenue (111.5M), but all five categories are within about 3% of each other.
- **Store:** S005 has the highest revenue (111.71M); S003 sold the most units.
- **Region:** East leads with 138.71M; all four regions are within about 2% of each other.
- **Trend:** Monthly sales are stable, with small dips each February.
- **Products:** P0016 is the fastest-moving (508K units) and P0002 the slowest (488K), a gap of only about 4%.
- **Stock levels:** Every store has a similar share of low-stock and overstock records. Overstock records are about twice as common as low-stock records.
- **Discounts:** Average units sold stays around 136 at every discount level (0% to 20%), so discounts show almost no effect in this dataset.

## Project Structure

```
01_Raw_Data/        original dataset (not modified)
02_Cleaned_Data/    data cleaning notes
03_Excel_Work/      Excel workbook (revenue column, PivotTable, chart)
04_SQL/             SQL scripts (database, table, import, analysis queries)
05_PowerBI/         Power BI report (.pbix)
06_Documentation/   data dictionary
07_Screenshots/     dashboard image
```

## SQL Scripts

| File | Purpose |
|---|---|
| 01_create_database.sql | Create the database |
| 02_create_table.sql | Create the table |
| 03_load_data.sql | Import the CSV |
| 04_data_check.sql | Validate the row count and totals |
| 05 to 08 | Sales by category, store, region, and month |
| 09_product_ranking.sql | Fast-moving vs slow-moving products |
| 10_stock_levels.sql | Low-stock and overstock records by store |
| 11_discount_effect.sql | Effect of discounts on units sold |

## Limitations

- The dataset is synthetic, so differences between stores, regions, and products are small.
- The same Product ID appears under different categories and regions in different rows, so category and region are treated as per-row attributes.
- January 2024 has only one day of data and is excluded from the monthly trend chart.