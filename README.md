# Fashion eCommerce Sales Analysis (MySQL + Tableau)

An end-to-end data analysis project on a fashion eCommerce store.
I cleaned and analysed the data with SQL (MySQL) and built a 6-chart dashboard in Tableau.

**Live dashboard:** (https://public.tableau.com/app/profile/jannat.batra4430/viz/FashioneCommerceSalesAnalysis/Dashboard1?publish=yes)

## Dataset
- theLook eCommerce dataset (Looker), Kaggle CSV version by Mustafa Keser
- Synthetic (fictional) data, commonly used for practice
- Tables used: `users` (100,000 rows), `orders` (125,226), `order_items` (181,759), `products` (29,120)
- Data runs from 6 Jan 2019 to 21 Jan 2024, so Jan 2019 and Jan 2024 are partial months

## Tools
- MySQL 8.0 (MySQL Workbench)
- Tableau Desktop Public Edition

## What I did
1. Created the database and tables, and loaded the CSV files with `LOAD DATA INFILE`
2. Cleaned the data: turned empty cells into `NULL` with `NULLIF`, and converted text dates to `DATETIME` using `LEFT()` and `ALTER TABLE`
3. Answered 6 business questions with SQL
4. Exported the results and built a dashboard in Tableau

## Business questions and findings
1. **How many users signed up each year?** About 19.3K to 19.4K per year from 2019 to 2023.
2. **How many orders per year?** Orders grew from 2,538 (2019) to 59,041 (2023), while signups stayed flat.
3. **What happens to orders?** About 25% are cancelled (14.9%) or returned (10.0%).
4. **Which categories are returned most?** Return rates are similar everywhere (9.2% to 11.4%), so category is not a driver of returns.
5. **Top 3 categories per department?** Women: Intimates, Dresses, Maternity. Men: Jeans, Underwear, Tops & Tees. Intimates leads by a wide margin (13,474 items).
6. **How did monthly revenue grow?** From about 1.5K (Jan 2019) to about 620K (Jan 2024, partial month). Cancelled and returned items are excluded.

## SQL skills used
- Joins and aliases
- Aggregate and date functions: `COUNT`, `SUM`, `ROUND`, `YEAR`, `DATE_FORMAT`
- `CASE WHEN`, subqueries, `NULLIF`
- CTEs (`WITH`), including multiple CTEs
- Window functions: `RANK() OVER (PARTITION BY ...)`, `LAG()`

## Files
- `fashion_sql_project.sql` contains all the SQL queries from this project
