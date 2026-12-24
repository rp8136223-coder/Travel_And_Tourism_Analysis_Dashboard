# Tours & Travel Booking Analysis

Analysis of 3,000 tour bookings (booking dates January 2024 to December 2025) using **Excel** and **MySQL**: data preparation, pivot tables, an interactive dashboard with slicers, and nine SQL business questions.

## Key figures

| Metric | Value |
|---|---|
| Total bookings | 3,000 |
| Completed / cancelled | 2,650 / 350 |
| Completed revenue | ₹28.6 crore |
| Average completed booking value | ₹1,08,014 |
| Cancellation rate | 11.67% |
| Average customer rating | 4.00 out of 5 (2,072 rated bookings) |

## Insights

- **Goa** is the most booked destination (398 bookings).
- **Beach** is the most popular package category (1,061 bookings, 35.4%).
- **International** trips bring 59.5% of completed revenue from about a third of bookings.
- **Winter** (December to February travel) is the busiest season with 847 bookings.
- Travellers aged **30–44** are the largest group (1,001 bookings).
- **November** is the most popular travel month (334 bookings).
- **Thailand** earns the most completed revenue; **Dubai** loses the most value to cancellations.

## Repository structure

```
├── data/tours_travel_bookings.csv        # booking data (25 columns)
├── excel/tours_travel_analysis.xlsx      # dashboard, pivot tables, KPIs, insights
├── sql/01_schema_and_load.sql            # creates the table and loads the CSV
└── sql/02_analysis_queries.sql           # nine business questions
```

## How to run

1. Open the workbook in desktop Excel and go to the `dashboard` sheet.
2. For SQL (MySQL 8.0+), enable `local_infile` on the server, then from the repository root run:

```bash
mysql --local-infile=1 -u root -p < sql/01_schema_and_load.sql
mysql -u root -p < sql/02_analysis_queries.sql
```

## Note on ratings

928 bookings have no rating. The workbook’s KPI (2.76) counts them as zero; the average of actual ratings is 4.00. The SQL load script keeps them as `NULL`.

## Tools

Microsoft Excel (formulas, pivot tables, charts, slicers) and MySQL.
