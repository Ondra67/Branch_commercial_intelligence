Fastenal Sales Analytics 2025: SQL Infrastructure & Business Insights
    Status projektu: Work in Progress
Fáze 1: SQL Architektura & Data Audit – DOKONČENO

Fáze 2: BI Vizualizace v Power BI – PROBÍHÁ

    Přehled projektu
Tento projekt demonstruje proces zpracování transakčních dat společnosti Fastenal. Cílem první fáze bylo vybudování robustního SQL úložiště na hvězdicovém schématu, provedení auditu kvality dat a příprava analytických pohledů pro finanční reporting.

        Klíčová metrika: Validovaný roční obrat za rok 2025 ve výši 119,2 mil. CZK.

1. Datová Architektura (Star Schema)
Pro zajištění integrity a výkonu jsem navrhl Hvězdicové schéma (Star Schema). Toto rozdělení umožňuje efektivní filtrování prodejů podle atributů zákazníků a produktů.

fact_sales: 4 000 transakčních záznamů (množství, ceny, náklady).

dim_customers: 15 klíčových zákazníků rozdělených do segmentů (Automotive, Strojírenství, Health&Food).

dim_products: Katalog 18 produktů napříč kategoriemi (Spojovací materiál, OOPP, Nářadí).

SQL
-- Příklad vazeb mezi tabulkami
ALTER TABLE fact_sales
ADD FOREIGN KEY (customerID) REFERENCES dim_customers(customerID),
ADD FOREIGN KEY (productID) REFERENCES dim_products(productID);


2. Data Quality Audit & Validace
Jako analytik jsem se zaměřil na identifikaci anomálií, které by mohly zkreslit výsledné reporty:

Oprava struktury: Doplnění sloupce orderDate (DATE) po identifikaci chyby v původním exportním formátu.

Analýza ziskovosti: Vyhledání objednávek se zápornou marží (unitPrice <= unitCost).

Verifikace unikátnosti: Kontrola integrity primárních klíčů (orderID), potvrzující 4 000 unikátních záznamů bez duplicit.

3. SQL Business Logika (Single Source of Truth)
Všechny klíčové metriky jsem sjednotil do SQL View v_sales_performance. Tím je zajištěno, že Power BI bude pracovat s již předpočítanými a vyčištěnými daty.

Metriky definované v SQL:

Revenue (Obrat): qty * unitPrice

Profit (Zisk): Revenue - Cost

Margin % (Marže): Relativní ziskovost každého řádku.

Pokročilé Window Functions
Pro sledování tempa růstu jsem implementoval kumulativní součty (Running Totals) segmentované podle odvětví.


        Hlavní zjištění (SQL Fáze)
Validace objemu: Celkový obrat 119,2 mil. CZK odpovídá realitě dat, i když výrazně převyšuje původní odhady (způsobeno vysokými jednotkovými cenami u specifických položek).

Identifikace rizik: Odhalil jsem transakce s hraniční nebo zápornou marží, které budou v BI dashboardu zvýrazněny pro revizi cenotvorby.