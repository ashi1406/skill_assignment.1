-- ============================================
-- File Name: orders.sql
-- Description: Orders table with constraints
-- ============================================

-- Drop table if it already exists (for reruns)
DROP TABLE IF EXISTS orders;

-- 1. Create Orders table with constraints
CREATE TABLE orders (
    order_id INT NOT NULL UNIQUE,
    customer_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    order_date DATE DEFAULT CURRENT_DATE
);

-- 2. Insert 5 valid sample orders
INSERT INTO orders (order_id, customer_id, product_id, quantity)
VALUES
    (1, 101, 1001, 2),
    (2, 102, 1002, 1),
    (3, 103, 1003, 5),
    (4, 104, 1004, 3),
    (5, 105, 1005, 4);

-- 3. Display table data
SELECT * FROM orders;

-- ============================================
-- 4. DELIBERATE CONSTRAINT VIOLATIONS
-- (Keep these commented for submission)
-- ============================================

-- ❌ Violation 1: Duplicate order_id (UNIQUE constraint)
-- INSERT INTO orders VALUES (1, 106, 1006, 2, CURRENT_DATE);

-- ❌ Violation 2: Quantity <= 0 (CHECK constraint)
-- INSERT INTO orders VALUES (6, 107, 1007, 0, CURRENT_DATE);

-- ❌ Violation 3: NULL value in NOT NULL column
-- INSERT INTO orders (order_id, customer_id, product_id, quantity)
-- VALUES (7, NULL, 1008, 1);
