import duckdb
from pathlib import Path

con = duckdb.connect("data/copilote_pricing.duckdb")

# Exécute les fichiers SQL dans l'ordre de leur numéro
for fichier in sorted(Path("sql/silver").glob("*.sql")):
    print("→", fichier.name)
    con.execute(fichier.read_text(encoding="utf-8"))

print(con.sql("""
    SELECT 'stg_product' AS table_argent, COUNT(*) AS lignes FROM stg_product
    UNION ALL SELECT 'stg_order_lines', COUNT(*) FROM stg_order_lines
    UNION ALL SELECT 'rej_order_lines', COUNT(*) FROM rej_order_lines
"""))
con.close()