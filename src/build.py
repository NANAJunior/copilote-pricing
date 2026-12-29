import duckdb
from pathlib import Path

con = duckdb.connect("data/copilote_pricing.duckdb")

for couche in ["silver", "gold", "marts"]:
    for fichier in sorted(Path(f"sql/{couche}").glob("*.sql")):
        print(f"[{couche}] {fichier.name}")
        con.execute(fichier.read_text(encoding="utf-8"))

print("\nTables de la couche marts :")
for (table,) in con.execute(
        "SELECT table_name FROM information_schema.tables "
        "WHERE table_name LIKE 'mart_%' ORDER BY 1").fetchall():
    n = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(f"  {table:28s} {n:>7} lignes")

con.close()