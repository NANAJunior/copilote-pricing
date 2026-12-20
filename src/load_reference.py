import duckdb
from pathlib import Path

con = duckdb.connect("data/copilote_pricing.duckdb")

for fichier in sorted(Path("data/reference").glob("raw_*.csv")):
    table = fichier.stem          # nom du fichier sans .csv -> nom de la table
    con.execute(f"""
        CREATE OR REPLACE TABLE {table} AS
        SELECT *, current_timestamp AS loaded_at
        FROM read_csv_auto('{fichier.as_posix()}', header = true)
    """)
    n = con.execute(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
    print(f"{table:30s} {n} lignes")

con.close()