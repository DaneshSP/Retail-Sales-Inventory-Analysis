# Data Cleaning Notes

## Checks performed

| Check | Result |
|---|---|
| Row and column count | 73,100 rows, 15 columns |
| Missing values | None |
| Duplicate rows | None |
| Date range | 2022-01-01 to 2024-01-01 |
| Data types | Validated in Power Query (Date as date, IDs and labels as text, counts as whole numbers, prices and forecasts as decimals) |

## Result

The dataset was already clean, so no rows were removed or edited. The original CSV in `01_Raw_Data` was kept unchanged, and no separate cleaned file was needed.

## Transformations added for analysis

- **Revenue** = Units Sold x Price (added in Excel, SQL, and Power BI)
- **Month** = Date formatted as yyyy-MM (added in Power BI for the monthly trend)
- **January 2024** excluded from the monthly trend chart because it has only one day of data

## Known data issues (not changed)

- The same Product ID appears under different categories and regions in different rows.
- Demand Forecast has some negative values (minimum -9.99). This column was not used in the analysis.