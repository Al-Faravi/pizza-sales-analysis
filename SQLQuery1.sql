--KPI Requirement

SELECT * FROM pizza_sales

SELECT SUM(total_price) / COUNT(DISTINCT order_id) AS AVG_order_value from pizza_sales

SELECT SUM(quantity) AS Total_pizza_sold from pizza_sales

SELECT COUNT(DISTINCT order_id) AS total_orders from pizza_sales

SELECT CAST(
         CAST(SUM(quantity) AS DECIMAL(10,2)) / 
         CAST(COUNT(DISTINCT order_id) AS DECIMAL(10,2)) 
       AS DECIMAL(10,2)) AS avg_pizza_per_order  
FROM pizza_sales


---Chart requirement

SELECT DATENAME(DW, order_date) as order_day, COUNT(DISTINCT order_id) AS Total_Orders from pizza_sales
GROUP BY DATENAME(DW, order_date)


SELECT DATENAME(MONTH, order_date) AS Month_Name, COUNT(DISTINCT order_id) AS Total_orders
from pizza_sales
GROUP BY DATENAME(MONTH, order_date)
ORDER By Total_orders DESC


SELECT 
  pizza_category, 
  SUM(total_price) AS Total_sales, 
  CAST(
    SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza_sales) 
    AS DECIMAL(10,2)
  ) AS Percentage_of_sales
FROM pizza_sales
GROUP BY pizza_category;



SELECT 
  pizza_size, 
  CAST(SUM(total_price) AS DECIMAL(10,2)) AS Total_Sales, 
  CAST(
    SUM(total_price) * 100.0 / (SELECT SUM(total_price) FROM pizza_sales ) 
    AS DECIMAL(10,2)
  ) AS percentage_of_sales
FROM pizza_sales
GROUP BY pizza_size
ORDER BY percentage_of_sales DESC;

SELECT TOP 5 pizza_name , SUM(quantity) AS total_Quantity FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_Quantity DESC 

SELECT TOP 5 pizza_name , COUNT(DISTINCT order_id) AS Total_orders FROM pizza_sales
GROUP BY pizza_name
ORDER BY Total_orders DESC 



SELECT TOP 5 pizza_name , SUM(total_price) AS total_revenue FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue DESC 

SELECT TOP 5 pizza_name , SUM(total_price) AS total_revenue FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_revenue ASC 