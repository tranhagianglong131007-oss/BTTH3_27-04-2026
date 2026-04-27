CREATE DATABASE btth3;
USE btth3;

-- Bảng Customers
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    phone VARCHAR(20)
);

-- Bảng Categories
CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

-- Bảng Products
CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category_id INT,
    price DECIMAL(12,2),
    FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

-- Bảng Orders
CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status VARCHAR(20),
    total_amount DECIMAL(12,2),
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);

-- Bảng OrderDetails
CREATE TABLE OrderDetails (
    order_detail_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    price DECIMAL(12,2),
    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);

-- thêm dữ liệu mẫu

INSERT INTO Customers VALUES
(1, 'Nguyen Van A', '0901234567'),
(2, 'Tran Thi B', '0912345678'),
(3, 'Le Van C', '0923456789');


INSERT INTO Categories VALUES
(1, 'Thực phẩm'),
(2, 'Đồ uống'),
(3, 'Gia dụng');


INSERT INTO Products VALUES
(1, 'Gạo ST25', 1, 20000),
(2, 'Mì gói Hảo Hảo', 1, 3500),
(3, 'Nước ngọt Coca-Cola', 2, 10000),
(4, 'Nước suối Lavie', 2, 5000),
(5, 'Nồi cơm điện Sharp', 3, 1200000);


INSERT INTO Orders VALUES
(1, 1, '2026-04-01', 'completed', 20500),
(2, 2, '2026-04-02', 'completed', 1210000),
(3, 3, '2026-04-03', 'pending', 10000),
(4, 1, '2026-04-04', 'completed', 600000);


INSERT INTO OrderDetails VALUES
(1, 1, 1, 1, 20000),
(2, 1, 2, 1, 3500),
(3, 2, 5, 1, 1200000),
(4, 3, 3, 1, 10000),
(5, 4, 1, 10, 200000),
(6, 4, 3, 20, 200000),
(7, 4, 4, 40, 200000);


-- Tổng doanh thu siêu thị
SELECT SUM(total_amount) AS 'Tổng doanh thu'
FROM Orders
WHERE status = 'completed';

-- Sản phẩm giá cao hơn trung bình
SELECT product_name, price
FROM Products
WHERE price > (SELECT AVG(price) FROM Products);


-- Thống kê danh mục
SELECT c.category_name AS 'Tên doanh mục',
       COUNT(p.product_id) AS 'Số lượng sản phâmr',
       AVG(p.price) AS 'Giá trung bình'
FROM Products p
JOIN Categories c ON p.category_id = c.category_id
GROUP BY c.category_name;


-- Khách hàng chi > 500.000đ
SELECT cu.customer_name AS 'Tên khách hàng',
       SUM(o.total_amount) AS 'Tổng tiền trả'
FROM Orders o
JOIN Customers cu ON o.customer_id = cu.customer_id
WHERE o.status = 'completed'
GROUP BY cu.customer_name
HAVING SUM(o.total_amount) > 500000;

