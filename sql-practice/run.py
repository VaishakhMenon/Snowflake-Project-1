#!/usr/bin/env python3
"""Run one SQL query against the practice database and print the result.

Usage:
    python3 sql-practice/run.py "SELECT * FROM customers"
    echo "SELECT * FROM customers" | python3 sql-practice/run.py

If the query has a mistake, the database's own error message is printed.
Reading that error is part of the lesson.
"""
import os
import sys
import duckdb

HERE = os.path.dirname(os.path.abspath(__file__))
DB_PATH = os.path.join(HERE, "practice.duckdb")


def main():
    if len(sys.argv) > 1:
        query = " ".join(sys.argv[1:])
    else:
        query = sys.stdin.read()
    query = query.strip().rstrip(";")
    if not query:
        print("No query provided.")
        return
    if not os.path.exists(DB_PATH):
        print("Database not found. Run: python3 sql-practice/build_db.py")
        return
    con = duckdb.connect(DB_PATH)
    try:
        con.sql(query).show(max_rows=100, max_width=240)
    except Exception as exc:
        print("SQL error (read this carefully, then we fix it together):")
        print(f"  {type(exc).__name__}: {exc}")
    finally:
        con.close()


if __name__ == "__main__":
    main()
