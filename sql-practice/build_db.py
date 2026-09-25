#!/usr/bin/env python3
"""(Re)build the practice DuckDB database from schema.sql.

Safe to run any time. It drops and recreates everything from schema.sql,
so if the data ever gets messed up during practice, just run this again:

    python3 sql-practice/build_db.py
"""
import os
import duckdb

HERE = os.path.dirname(os.path.abspath(__file__))
DB_PATH = os.path.join(HERE, "practice.duckdb")
SCHEMA = os.path.join(HERE, "schema.sql")


def main():
    if os.path.exists(DB_PATH):
        os.remove(DB_PATH)
    con = duckdb.connect(DB_PATH)
    with open(SCHEMA) as f:
        con.execute(f.read())
    for table in ["customers", "products", "orders", "order_items"]:
        count = con.sql(f"SELECT COUNT(*) FROM {table}").fetchone()[0]
        print(f"  {table:12} {count:3} rows")
    con.close()
    print(f"Built {DB_PATH}")


if __name__ == "__main__":
    main()
