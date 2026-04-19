CREATE TABLE customers (
  id INT PRIMARY KEY,
  name VARCHAR(255),
  email VARCHAR(255),
  phone VARCHAR(20),
  address VARCHAR(255)
);

CREATE TABLE orders (
  id INT PRIMARY KEY,
  customer_id INT,
  order_date DATE,
  total DECIMAL(10, 2),
  FOREIGN KEY (customer_id) REFERENCES customers (id)
);

INSERT INTO customers (id, name, email, phone, address)
VALUES
(1, 'John Doe', 'john@example.com', '123-456-7890', '123 Main St'),
(2, 'Jane Doe', 'jane@example.com', '987-654-3210', '456 Elm St'),
(3, 'Bob Smith', 'bob@example.com', '', '789 Oak St'),
(4, NULL, 'alice@example.com', '555-123-4567', '321 Pine St'),
(5, 'Mike Johnson', '', '111-222-3333', '901 Maple St');

INSERT INTO orders (id, customer_id, order_date, total)
VALUES
(1, 1, '2022-01-01', 100.00),
(2, 1, '2022-01-15', 200.00),
(3, 2, '2022-02-01', 50.00),
(4, 3, '2022-03-01', 150.00),
(5, NULL, '2022-04-01', 250.00);

SELECT 
  c.id, 
  c.name, 
  c.email, 
  c.phone, 
  c.address, 
  o.id AS order_id, 
  o.order_date, 
  o.total
FROM 
  customers c 
  LEFT JOIN orders o ON c.id = o.customer_id
WHERE 
  c.name IS NOT NULL AND c.email IS NOT NULL AND c.phone IS NOT NULL AND c.address IS NOT NULL
  AND o.id IS NOT NULL AND o.customer_id IS NOT NULL AND o.order_date IS NOT NULL AND o.total IS NOT NULL;

UPDATE customers
SET phone = '000-000-0000'
WHERE phone = '';

UPDATE customers
SET address = 'Unknown'
WHERE address = '';

UPDATE orders
SET customer_id = 1
WHERE customer_id IS NULL;

DELETE FROM customers
WHERE name IS NULL;

DELETE FROM orders
WHERE id IS NULL;

SELECT 
  c.id, 
  c.name, 
  c.email, 
  c.phone, 
  c.address, 
  o.id AS order_id, 
  o.order_date, 
  o.total
FROM 
  customers c 
  LEFT JOIN orders o ON c.id = o.customer_id
WHERE 
  c.name IS NOT NULL AND c.email IS NOT NULL AND c.phone IS NOT NULL AND c.address IS NOT NULL
  AND o.id IS NOT NULL AND o.customer_id IS NOT NULL AND o.order_date IS NOT NULL AND o.total IS NOT NULL;

SELECT 
  COUNT(*) AS total_customers
FROM 
  customers
WHERE 
  name IS NOT NULL AND email IS NOT NULL AND phone IS NOT NULL AND address IS NOT NULL;

SELECT 
  COUNT(*) AS total_orders
FROM 
  orders
WHERE 
  customer_id IS NOT NULL AND order_date IS NOT NULL AND total IS NOT NULL;