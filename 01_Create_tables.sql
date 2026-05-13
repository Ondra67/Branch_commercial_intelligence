-- Cíl: Vytvořit robustní strukturu pro uložení obchodních dat (Star Schema).

-- Vytvoření dedikovaného prostoru pro analýzu
CREATE DATABASE IF NOT EXISTS fastenal_analytics;

-- Tabulka dimenzí: Zákazníci
-- Ukládá statické informace o klientech a jejich segmentech.
CREATE TABLE dim_customers (
customerID INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR (40),  
segment VARCHAR (30),
acquisitionDate DATE
);

-- Tabulka dimenzí: Produkty
-- Obsahuje katalog produktů rozdělený do kategorií.
CREATE TABLE dim_products (
productID INT AUTO_INCREMENT PRIMARY KEY,
productName VARCHAR (30),
category VARCHAR (30),
vendorID INT
);

-- Faktová tabulka: Prodeje
-- Srdce databáze. Zde se ukládají jednotlivé transakce.
CREATE TABLE fact_sales (
orderID INT AUTO_INCREMENT PRIMARY KEY,  
customerID INT NOT NULL, 
productID INT NOT NULL,
qty INT,
unitPrice DECIMAL (10,2),
unitCost DECIMAL (10,2),

-- Definice vztahů (Relational Integrity)
-- Zajišťuje, že prodej nelze přiřadit neexistujícímu zákazníkovi nebo produktu.
FOREIGN KEY (customerID) REFERENCES dim_customers(customerID)
ON DELETE CASCADE
ON UPDATE CASCADE,
FOREIGN KEY (productID) REFERENCES dim_products(productID)
ON DELETE CASCADE
ON UPDATE CASCADE
);