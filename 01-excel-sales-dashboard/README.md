# Sales Dashboard (Excel)

## Business question
How did sales perform from April to June 2026, and which products and cities drive them?

## Data
- Simulated retail orders created for practice (150 orders, April to June 2026)
- 5 cities, 3 categories, 9 products
- Two tables: Orders and Products

## What I did
- Used VLOOKUP to bring product names, prices, and categories into the orders table
- Calculated total sales and labelled each order High, Medium, or Low with a nested IF
- Built pivot tables and charts for sales by category and by month
- Built a dashboard with four KPIs: total sales, number of orders, average order value, and top city

## Dashboard
!Sales dashboard(dashboard.png)

## Key findings
- Total sales were ₦10.7 million across 150 orders, and Groceries brought in 56% of the revenue
- Sales dipped 16% in May, then rose 50% in June, the strongest month
- Abuja led all cities with ₦2.5 million, and Lagos came last with ₦1.6 million

## Recommendations
- Investigate what drove the increase in June, so it can be repeated
- Look into why Lagos has the lowest sales

## Limitations
- The data is simulated and covers only three months, so the findings describe this practice dataset, not a real business.

## Tools
Excel 2016: pivot tables, SUMIFS, COUNTIFS, VLOOKUP, IF, INDEX/MATCH, charts

## Files
- `Excel_Sales_Dashboard.xlsx`: the workbook
- `dashboard.png`: screenshot of the dashboard
