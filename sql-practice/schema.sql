-- Practice database for SQL lessons.
-- E-commerce theme, chosen to echo the Olist project (customers, products, orders).
-- This file is the single source of truth for the data. Rebuild any time with build_db.py.

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

-- ---------------------------------------------------------------------------
-- customers: one row per person who signed up
-- ---------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id  INTEGER PRIMARY KEY,
    first_name   VARCHAR,
    last_name    VARCHAR,
    city         VARCHAR,
    state        VARCHAR,     -- Brazilian state code (SP, RJ, MG, ...)
    signup_date  DATE
);

INSERT INTO customers VALUES
(1,  'Ana',      'Silva',    'Sao Paulo',      'SP', '2023-01-15'),
(2,  'Bruno',    'Costa',    'Rio de Janeiro', 'RJ', '2023-02-20'),
(3,  'Carla',    'Souza',    'Belo Horizonte', 'MG', '2023-02-28'),
(4,  'Diego',    'Santos',   'Sao Paulo',      'SP', '2023-03-10'),
(5,  'Elena',    'Oliveira', 'Salvador',       'BA', '2023-05-05'),
(6,  'Felipe',   'Lima',     'Porto Alegre',   'RS', '2023-06-12'),
(7,  'Gabriela', 'Rocha',    'Rio de Janeiro', 'RJ', '2023-07-01'),
(8,  'Hugo',     'Almeida',  'Sao Paulo',      'SP', '2023-08-19'),
(9,  'Isabela',  'Martins',  'Belo Horizonte', 'MG', '2023-09-23'),
(10, 'Joao',     'Pereira',  'Curitiba',       'PR', '2023-10-30'),
(11, 'Karina',   'Ferreira', 'Salvador',       'BA', '2024-01-08'),
(12, 'Lucas',    'Barbosa',  'Sao Paulo',      'SP', '2024-02-14');

-- ---------------------------------------------------------------------------
-- products: the catalog
-- ---------------------------------------------------------------------------
CREATE TABLE products (
    product_id    INTEGER PRIMARY KEY,
    product_name  VARCHAR,
    category      VARCHAR,
    price         DECIMAL(10,2)
);

INSERT INTO products VALUES
(1,  'Wireless Mouse', 'Electronics',  79.90),
(2,  'Keyboard',       'Electronics', 149.90),
(3,  'Coffee Mug',     'Home',         29.90),
(4,  'Desk Lamp',      'Home',         89.90),
(5,  'Notebook',       'Stationery',   19.90),
(6,  'Backpack',       'Accessories', 199.90),
(7,  'Water Bottle',   'Accessories',  49.90),
(8,  'Headphones',     'Electronics', 299.90),
(9,  'Plant Pot',      'Home',         39.90),
(10, 'Pen Set',        'Stationery',   24.90);

-- ---------------------------------------------------------------------------
-- orders: one row per order. shipped_date is NULL while pending or cancelled.
-- ---------------------------------------------------------------------------
CREATE TABLE orders (
    order_id      INTEGER PRIMARY KEY,
    customer_id   INTEGER REFERENCES customers(customer_id),
    order_date    DATE,
    status        VARCHAR,     -- delivered, shipped, pending, cancelled
    shipped_date  DATE         -- NULL when not yet shipped
);

INSERT INTO orders VALUES
(1,  1,  '2024-01-05', 'delivered', '2024-01-08'),
(2,  1,  '2024-02-10', 'delivered', '2024-02-13'),
(3,  2,  '2024-01-20', 'delivered', '2024-01-23'),
(4,  3,  '2024-02-15', 'shipped',   '2024-02-18'),
(5,  3,  '2024-03-01', 'delivered', '2024-03-04'),
(6,  4,  '2024-03-05', 'delivered', '2024-03-08'),
(7,  5,  '2024-01-25', 'cancelled', NULL),
(8,  6,  '2024-02-28', 'delivered', '2024-03-02'),
(9,  7,  '2024-03-10', 'shipped',   '2024-03-13'),
(10, 8,  '2024-01-12', 'delivered', '2024-01-15'),
(11, 8,  '2024-02-22', 'delivered', '2024-02-25'),
(12, 8,  '2024-03-15', 'pending',   NULL),
(13, 9,  '2024-02-05', 'delivered', '2024-02-08'),
(14, 10, '2024-03-20', 'shipped',   '2024-03-23'),
(15, 1,  '2024-03-25', 'pending',   NULL),
(16, 2,  '2024-03-28', 'delivered', '2024-03-31'),
(17, 5,  '2024-04-02', 'delivered', '2024-04-05'),
(18, 6,  '2024-04-10', 'delivered', '2024-04-13'),
(19, 7,  '2024-04-15', 'pending',   NULL),
(20, 4,  '2024-04-20', 'delivered', '2024-04-23');

-- ---------------------------------------------------------------------------
-- order_items: the line items inside each order (an order can have many)
-- ---------------------------------------------------------------------------
CREATE TABLE order_items (
    order_id    INTEGER REFERENCES orders(order_id),
    product_id  INTEGER REFERENCES products(product_id),
    quantity    INTEGER,
    PRIMARY KEY (order_id, product_id)
);

INSERT INTO order_items VALUES
(1,  1,  1),
(1,  3,  2),
(2,  5,  3),
(3,  8,  1),
(4,  2,  1),
(4,  1,  1),
(5,  4,  1),
(6,  6,  1),
(7,  7,  2),
(8,  3,  4),
(9,  8,  1),
(9,  2,  1),
(10, 5,  2),
(10, 10, 1),
(11, 9,  3),
(12, 1,  1),
(13, 6,  1),
(13, 7,  1),
(14, 2,  1),
(15, 8,  1),
(16, 4,  2),
(17, 3,  1),
(17, 9,  2),
(18, 10, 5),
(19, 7,  1),
(20, 6,  1),
(20, 1,  1);
