# Data Dictionary

Source: Kaggle, *Retail Store Inventory Forecasting Dataset* (synthetic). 73,100 rows, 15 columns, no missing values, no duplicate rows.

| Column | Type | Description | Values / Range |
|---|---|---|---|
| Date | Date | Date of the record | 2022-01-01 to 2024-01-01 |
| Store ID | Text | Store identifier | S001 to S005 |
| Product ID | Text | Product identifier | P0001 to P0020 |
| Category | Text | Product category | Clothing, Electronics, Furniture, Groceries, Toys |
| Region | Text | Region of the record | East, North, South, West |
| Inventory Level | Whole number | Units in stock | 50 to 500 |
| Units Sold | Whole number | Units sold that day | 0 to 499 |
| Units Ordered | Whole number | Units ordered for restocking | 20 to 200 |
| Demand Forecast | Decimal | Forecasted demand in units | -9.99 to 518.55 |
| Price | Decimal | Selling price per unit | 10.00 to 100.00 |
| Discount | Whole number | Discount percentage applied | 0, 5, 10, 15, 20 |
| Weather Condition | Text | Weather on that day | Cloudy, Rainy, Snowy, Sunny |
| Holiday/Promotion | Whole number | 1 if a holiday or promotion, otherwise 0 | 0, 1 |
| Competitor Pricing | Decimal | Competitor's price for a similar product | 5.03 to 104.94 |
| Seasonality | Text | Season of the year | Autumn, Spring, Summer, Winter |

## Calculated Fields

| Field | Formula | Where used |
|---|---|---|
| Revenue | Units Sold x Price | Excel, SQL, Power BI |
| Low-stock record | Inventory Level < 100 | SQL, Power BI |
| Overstock record | Inventory Level > 400 | SQL, Power BI |
| Month | Date formatted as yyyy-MM | Power BI |

## Data Notes

- The same Product ID appears under different categories and regions in different rows.
- Demand Forecast has some negative values (minimum -9.99), which is not realistic for a demand forecast. It was not used in the analysis.
- January 2024 contains only one day of data.