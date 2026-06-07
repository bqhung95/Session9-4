-- Tạo bảng Sales
CREATE TABLE s9.Sales (
                       sale_id SERIAL PRIMARY KEY,
                       customer_id INTEGER NOT NULL,
                       product_id INTEGER NOT NULL,
                       sale_date DATE NOT NULL,
                       amount DECIMAL(10,2) NOT NULL
);

-- Chèn dữ liệu mẫu (100,000 giao dịch)
INSERT INTO s9.Sales (customer_id, product_id, sale_date, amount)
SELECT
    (random() * 1000)::INTEGER AS customer_id,  -- 1000 khách hàng
    (random() * 100)::INTEGER AS product_id,    -- 100 sản phẩm
    CURRENT_DATE - (random() * 365)::INTEGER AS sale_date,
    (random() * 500 + 10)::DECIMAL(10,2) AS amount
FROM generate_series(1, 100000);


-- Tạo View tổng hợp doanh số theo khách hàng
DROP VIEW IF EXISTS CustomerSales;

-- Tạo bảng thật
CREATE TABLE CustomerSales AS
SELECT
    customer_id,
    SUM(amount) as total_amount
FROM s9.Sales
GROUP BY customer_id;

-- Sau đó có thể update
UPDATE CustomerSales
SET total_amount = 5000
WHERE customer_id = 1;

-- Xem danh sách khách hàng có tổng amount > 1000
SELECT * FROM CustomerSales
WHERE total_amount > 1000
ORDER BY total_amount DESC;

SELECT * FROM CustomerSales WHERE customer_id = 1;
SELECT * FROM s9.Sales WHERE customer_id = 1 ORDER BY sale_id;
