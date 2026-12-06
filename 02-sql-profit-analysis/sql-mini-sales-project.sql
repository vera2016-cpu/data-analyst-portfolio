<?xml version="1.0" encoding="UTF-8"?><sqlb_project><db path="sales_practice.db" readonly="0" foreign_keys="1" case_sensitive_like="0" temp_store="0" wal_autocheckpoint="1000" synchronous="2"/><attached/><window><main_tabs open="structure browser pragmas query" current="3"/></window><tab_structure><column_width id="0" width="300"/><column_width id="1" width="0"/><column_width id="2" width="100"/><column_width id="3" width="1365"/><column_width id="4" width="0"/><expanded_item id="0" parent="1"/><expanded_item id="1" parent="1"/><expanded_item id="2" parent="1"/><expanded_item id="3" parent="1"/></tab_structure><tab_browse><table title="products" custom_title="0" dock_id="1" table="4,8:mainproducts"/><dock_state state="000000ff00000000fd0000000100000002000002480000020bfc0100000001fb000000160064006f0063006b00420072006f00770073006500310100000000000002480000011800ffffff000002480000000000000004000000040000000800000008fc00000000"/><default_encoding codec=""/><browse_table_settings><table schema="main" name="products" show_row_id="0" encoding="" plot_x_axis="" unlock_view_pk="_rowid_" freeze_columns="0"><sort/><column_widths><column index="1" value="69"/><column index="2" value="148"/><column index="3" value="93"/><column index="4" value="65"/><column index="5" value="66"/></column_widths><filter_values/><conditional_formats/><row_id_formats/><display_formats/><hidden_columns/><plot_y_axes/><global_filter/></table></browse_table_settings></tab_browse><tab_sql><sql name="sql_profit_analysis.sql" filename="C:/Users/hp/Desktop/Data_analysis_personal_training/sql_profit_analysis.sql">-- Reference to file &quot;C:/Users/hp/Desktop/Data_analysis_personal_training/sql_profit_analysis.sql&quot; (not supported by this version) --</sql><sql name="sql-mini-project">-- ===== Mini Project: Where does profit come from? =====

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

	       WHEN total_profit &amp;gt; 200000 THEN 'High profit'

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



</sql><current_tab id="1"/></tab_sql></sqlb_project>
