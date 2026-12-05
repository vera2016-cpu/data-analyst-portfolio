# Profit Analysis (SQL)

## Business question
Which products and cities earn the most profit, and where are we leaving money behind?

## Data
- Simulated retail data: a `sales` table (150 orders) and a `products` table (9 products).
- Created for practice, not real company data.

## What I did
- JOINed sales to products to get cost prices and calculate profit
- Used a subquery to calculate each product's and city's share of total profit
- Used a CTE and CASE WHEN to label products as High or Low profit

## Key findings
- Total profit was about ₦2.28 million
- Rice brings in 46.7% of sales but only 28.4% of profit, while Sneakers bring in 20.5% of sales and 28.5% of profit. Sneakers keep about 30% of each sale as profit, and Rice about 13%
- Abuja is the top city (23.7% of profit), while Lagos earns the least (14.5%)

## Recommendations
- Look at raising Rice margins, through price or cost
- Push high-margin products like Sneakers
- Investigate why Lagos earns the least profit

## Limitations
- The data is simulated and covers only three months, so the findings show patterns in this practice dataset, not a real business.

## Files
- `sql_profit_analysis.sql`: all queries with comments
- `sales_practice.db`: the SQLite database

## Tools
SQLite, DB Browser for SQLite
