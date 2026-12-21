import duckdb
from pathlib import Path

con = duckdb.connect("data/copilote_pricing.duckdb")

for couche in ["silver", "gold"]:
    for fichier in sorted(Path(f"sql/{couche}").glob("*.sql")):
        print(f"[{couche}] {fichier.name}")
        con.execute(fichier.read_text(encoding="utf-8"))

print("\nCouche or :")
for table in ["dim_date", "dim_product", "dim_customer", "dim_territory", "dim_salesperson",
              "dim_promotion", "dim_channel", "fact_sales", "fact_sales_quota"]:
    n = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(f"  {table:20s} {n:>8} lignes")

con.close()