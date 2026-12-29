CREATE TABLE IF NOT EXISTS sales (
    id INT PRIMARY KEY,
    product VARCHAR(50),
    category VARCHAR(30),
    amount INT,
    city VARCHAR(30)
);

INSERT INTO sales VALUES
(1, 'Laptop', 'Electronics', 55000, 'Noida'),
(2, 'Mouse', 'Electronics', 800, 'Delhi'),
(3, 'Chair', 'Furniture', 4500, 'Bareilly'),
(4, 'Desk', 'Furniture', 7000, 'Noida'),
(5, 'Headphones', 'Electronics', 2500, 'Meerut'),
(6, 'Monitor', 'Electronics', 12000, 'Delhi')
ON CONFLICT (id) DO NOTHING;

-- 1. Saara data dekho
SELECT * FROM sales;

-- 2. Sirf Electronics items
SELECT product, amount FROM sales WHERE category = 'Electronics';

-- 3. 5000 se upar wale products (mehange se sasta)
SELECT * FROM sales WHERE amount > 5000 ORDER BY amount DESC;

-- 4. Top 3 sabse mehange items
SELECT product, amount FROM sales ORDER BY amount DESC LIMIT 3;
