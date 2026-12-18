import duckdb
import pandas as pd
import pyodbc

# Connexion à la base source (l'"ERP")
SOURCE = pyodbc.connect(
    "DRIVER={ODBC Driver 17 for SQL Server};SERVER=localhost;"
    "DATABASE=AdventureWorks2022;Trusted_Connection=yes;TrustServerCertificate=yes;"
)

# Tables à extraire : nom dans DuckDB -> requête dans SQL Server
TABLES = {
    "raw_sales_order_header":         "SELECT * FROM Sales.SalesOrderHeader",
    "raw_sales_order_detail":         "SELECT * FROM Sales.SalesOrderDetail",
    "raw_product":                    "SELECT * FROM Production.Product",
    "raw_product_subcategory":        "SELECT * FROM Production.ProductSubcategory",
    "raw_product_category":           "SELECT * FROM Production.ProductCategory",
    "raw_product_cost_history":       "SELECT * FROM Production.ProductCostHistory",
    "raw_product_list_price_history": "SELECT * FROM Production.ProductListPriceHistory",
    "raw_special_offer":              "SELECT * FROM Sales.SpecialOffer",
    "raw_special_offer_product":      "SELECT * FROM Sales.SpecialOfferProduct",
    "raw_customer":                   "SELECT * FROM Sales.Customer",
    "raw_store":                      "SELECT BusinessEntityID, Name, SalesPersonID FROM Sales.Store",
    "raw_person":                     "SELECT BusinessEntityID, PersonType, FirstName, LastName FROM Person.Person",
    "raw_sales_territory":            "SELECT * FROM Sales.SalesTerritory",
    "raw_sales_person":               "SELECT * FROM Sales.SalesPerson",
    "raw_sales_person_quota_history": "SELECT * FROM Sales.SalesPersonQuotaHistory",
    "raw_currency_rate":              "SELECT * FROM Sales.CurrencyRate",
}

con = duckdb.connect("data/copilote_pricing.duckdb")

for name, query in TABLES.items():
    df = pd.read_sql(query, SOURCE)                       # E : extraction
    con.register("df", df)
    con.execute(f"CREATE OR REPLACE TABLE {name} AS "     # L : chargement en bronze
                f"SELECT *, current_timestamp AS loaded_at FROM df")
    con.unregister("df")
    print(f"{name:35s} {len(df):>8} lignes")

SOURCE.close()
con.close()