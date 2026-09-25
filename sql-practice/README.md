# SQL practice

A small e-commerce database for learning SQL from scratch to interview level.
The theme (customers, products, orders) echoes the Olist project so the skills
carry over. Engine is DuckDB, which behaves much like Snowflake SQL.

## The tables

**customers** — one row per person who signed up
`customer_id, first_name, last_name, city, state, signup_date`

**products** — the catalog
`product_id, product_name, category, price`

**orders** — one row per order (`shipped_date` is empty while pending or cancelled)
`order_id, customer_id, order_date, status, shipped_date`

**order_items** — the line items inside each order (an order can have several)
`order_id, product_id, quantity`

How they connect: an order belongs to one customer (`orders.customer_id`
points at `customers.customer_id`). An order has one or more line items
(`order_items.order_id` points at `orders.order_id`), and each line item is
one product (`order_items.product_id` points at `products.product_id`).

## How lessons work

You write SQL in the chat. Claude runs it against this database and shows you
the result, then you read the output together. You do not need to touch the
terminal.

## Commands (for reference)

Rebuild the database from scratch (safe any time):

```
python3 sql-practice/build_db.py
```

Run a single query:

```
python3 sql-practice/run.py "SELECT * FROM customers"
```
