-- Cíl: Verifikace čistoty dat a výpočet pokročilých metrik pro dashboardy.

-- 4.1 Kontrola integrity a existence objektů
SELECT * FROM v_sales_performance; -- Rychlý náhled na finální datovou sadu
SHOW FULL TABLES IN fastenal_analytics WHERE TABLE_TYPE LIKE 'VIEW'; -- Verifikace vytvořených pohledů

-- 4.2 Detekce cenových anomálií
-- Hledáme chyby v master datech (zapomenuté ceny nebo chyby v importu).
SELECT *
FROM fact_sales
WHERE unitPrice = 0 OR unitCost <= 0
;

-- 4.3 Detekce záporné marže
-- Identifikace objednávek, které jsou pro firmu ztrátové.
SELECT * 
FROM fact_sales
WHERE unitPrice <= unitCost
;

-- 4.4 Test na duplicity
-- Ověření, že primární klíč orderID je skutečně unikátní a nedošlo k dvojímu importu.
SELECT orderID, COUNT(*)
FROM fact_sales
GROUP BY orderID
HAVING COUNT(*) > 1;

-- 4.5 Identifikace "spících" zákazníků (Orphan Records)
-- Zjištění firem, které máme v databázi, ale zatím u nás nic nenakoupily.
SELECT c.name, c.segment
FROM dim_customers AS c
LEFT JOIN fact_sales AS s
	ON c.customerID = s.customerID
WHERE s.customerID IS NULL
;

-- 4.6 Pokročilá analytika: Kumulativní obrat po segmentech
-- Využití Window Functions pro výpočet křivek růstu.
-- PARTITION BY zajišťuje restart výpočtu pro každý segment zvlášť.
SELECT c.segment, 
		s.orderDate, 
        s.orderID, SUM(qty * unitPrice) OVER (PARTITION BY c.segment ORDER BY orderDate, orderID)  AS running_revenue_segment
FROM fact_sales AS s
JOIN dim_customers AS c
	ON s.customerID = c.customerID
;

