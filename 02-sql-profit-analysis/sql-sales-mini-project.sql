-- ===== Mini Project: Where does profit come from? =====

-- Question: Which products and cities earn the most profit,

-- and where are we leaving money behind?





-- 1. Profit by product, with share of total profit

SELECT s.product_name,

       SUM((s.unit_price - p.cost_price) * s.quantity) AS total_profit,

	   ROUND(100.0 * SUM((s.unit_price - p.cost_price) * s.quantity) / 

	   (SELECT SUM((s2.unit_price - p2.cost_price) * s2.quantity) 

	   FROM sales AS s2

	   JOIN products AS p2 ON s2.product_id = p2.product_id), 1) AS pct_of_total_profit

FROM sales AS s

JOIN products AS p ON s.product_id = p.product_id

GROUP BY s.product_name

ORDER BY pct_of_total DESC;	



-- 2. Profit by city, with share of total profit

SELECT s.city,

       SUM((s.unit_price - p.cost_price) * s.quantity) AS total_profit,

	   ROUND(100.0 * SUM((s.unit_price - p.cost_price) * s.quantity) / 

	   (SELECT SUM((s2.unit_price - p2.cost_price) * s2.quantity) 

	   FROM sales AS s2

	   JOIN products AS p2 ON s2.product_id = p2.product_id), 1) AS pct_of_total_profit

FROM sales AS s

JOIN products AS p ON s.product_id = p.product_id

GROUP BY s.city 

ORDER BY pct_of_total DESC;



-- 3. Label each product as High profit or Low profit

WITH product_profit AS (

    SELECT s.product_name,

	       SUM((s.unit_price - p.cost_price) * s.quantity) AS total_profit

    FROM sales AS s

	JOIN products AS p ON s.product_id = p.product_id

	GROUP BY s.product_name

)

SELECT product_name,

       total_profit,

	   CASE

	       WHEN total_profit &gt; 200000 THEN 'High profit'

		   ELSE 'Low profit'

	   END AS profit_group

FROM product_profit

ORDER BY total_profit DESC;



-- -- 4. Insight

-- Total profit was about 2.28 million naira. Sneakers earn the most profit (28.5%) and

-- Abuja is the top city (23.7%), while Lagos earns the least (14.5%).

-- Rice brings in 46.7% of sales but only 28.4% of profit, while Sneakers bring in

-- 20.5% of sales and 28.5% of profit, so Rice has a much thinner margin.

-- I would look at raising Rice margins (price or cost), push high-margin products

-- like Sneakers, and investigate why Lagos is underperforming.



