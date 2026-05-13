-- Cíl: Přizpůsobit tabulku pro import dat obsahujících časové razítko.

-- Doplnění chybějícího sloupce pro datum objednávky.
-- Sloupec vkládáme na druhou pozici (za orderID) pro lepší čitelnost tabulky.
ALTER TABLE fact_sales
ADD COLUMN orderDate DATE AFTER orderID;

-- Verifikace výsledné struktury tabulky před zahájením importu.
-- Tento příkaz potvrdí datové typy a pořadí sloupců.
DESCRIBE fact_sales;