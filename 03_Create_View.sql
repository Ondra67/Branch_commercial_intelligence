-- Cíl: Vytvořit sjednocenou tabulku se všemi klíčovými metrikami pro Power BI.

CREATE VIEW v_sales_performance AS
WITH Prodeje AS (
		-- Poddotaz pro sjednocení dat a základní výpočet obratu a nákladů
	SELECT c.name, c.segment, productName, category, s.qty, s.unitPrice, s.unitCost, s.orderDate,
		(qty * unitPrice) AS Total_Sales_CZK, 
        (qty * unitCost) AS Total_Cost_CZK
        
	FROM dim_customers AS c
		JOIN fact_sales AS s
		ON c.customerID = s.customerID
			JOIN dim_products AS p
			ON s.productID = p.productID
)
-- Finální selekce s výpočtem ziskovosti
SELECT *, 
		(Total_Sales_CZK - Total_Cost_CZK) AS Profit_CZK,
        ((Total_Sales_CZK - Total_Cost_CZK)/Total_Sales_CZK) AS Margin_pct
FROM Prodeje
;