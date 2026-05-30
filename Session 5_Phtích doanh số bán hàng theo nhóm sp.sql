-- Bảng sản phẩm
CREATE TABLE products (
    product_id  SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50)
);
-- Bảng đơn hàng
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    product_id INT REFERENCES products (product_id),
    quantity INT,
    total_price DECIMAL(10, 2)
);
INSERT INTO products (product_id, product_name, category)
VALUES (1, 'Laptop Dell', 'Electronics'),
       (2, 'IPhone 15', 'Electronics'),
       (3, 'Bàn học gỗ', 'Furniture'),
       (4, 'Ghế xoay', 'Furniture');
INSERT INTO orders (order_id, product_id, quantity, total_price)
VALUES (101, 1, 2, 2200),
       (102, 2, 3, 3300),
       (103, 3, 5, 2500),
       (104, 4, 4, 1600),
       (105, 1, 1, 1100);

SELECT p.category,
       SUM(o.total_price) AS total_sales,
       SUM(o.quantity) AS total_quantity
FROM orders o
         JOIN products p ON o.product_id = p.product_id
GROUP BY p.category
HAVING SUM(o.total_price) > 2000  -- HAVING chạy trước SELECT nên kh gọi theo alias được
ORDER BY total_sales DESC;

-- 1. Viết truy vấn hiển thị tổng doanh thu (SUM(total_price)) và số lượng sản phẩm bán được
-- (SUM(quantity)) cho từng nhóm danh mục (category)
-- a. Đặt bí danh cột như sau:
-- total_sales cho tổng doanh thu
-- total_quantity cho tổng số lượng
-- 2. Chỉ hiển thị những nhóm có tổng doanh thu lớn hơn 2000
-- 3. Sắp xếp kết quả theo tổng doanh thu giảm dần