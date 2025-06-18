# Consumer Goods Domain Ad-hoc Analysis

## Description
A data analysis project responding to targeted, ad-hoc business requests for a consumer goods company (AtliQ Hardware). By exploring point-in-time metrics across product categories, sales channels, and geographical markets, this project provides executives with the swift, actionable insights needed to refine operational strategies.

## Features
- **SQL-Driven Insights:** Directly queries an established database to resolve 10 distinct, complex business questions involving products, pricing, and regional growth.
- **Advanced Querying Techniques:** Employs window functions (`DENSE_RANK()`), common table expressions (`WITH`), and dynamic aggregations to calculate market contribution percentages, discount averages, and period-over-period differences.
- **Reporting & Visualization:** Includes an aggregated final report that visualizes the outcomes of the requested SQL data pulls.

## Tech Stack
- **Database:** Relational SQL (e.g., MySQL syntax)
- **Data Visualization:** Power BI

## Setup Steps
1. Import `atliq_hardware_db.sql` into your local SQL server environment.
2. Review the prompts outlined in `ad-hoc-requests.pdf`.
3. Open or execute the queries found in `ad-hoc-solutions.txt` against your local database instance to reproduce the metric outputs.

## Folder Notes
- **`atliq_hardware_db.sql`**: The complete database dump required to conduct the operations.
- **`ad-hoc-requests.pdf`**: The underlying business problems forming the scope of this project.
- **`ad-hoc-solutions.txt`**: Raw SQL scripts providing the analytical answers to the requests.
- **`Metadata.txt`**: Supplementary references explaining database context.
