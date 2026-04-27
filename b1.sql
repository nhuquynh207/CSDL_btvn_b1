create database mini_mart;
use mini_mart;
-- 1. customers
CREATE TABLE customers (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(15),
    address VARCHAR(255),
    customer_type ENUM('Normal', 'VIP') DEFAULT 'Normal'
);

-- 2. products
CREATE TABLE products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    price DECIMAL(10,2) CHECK (price >= 0),
    stock INT CHECK (stock >= 0)
);

-- 3. orders
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    status ENUM('completed', 'cancelled') DEFAULT 'completed',
    FOREIGN KEY (customer_id) REFERENCES customers(id)
);

-- 4. order_details
CREATE TABLE order_details (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT CHECK (quantity > 0),
    total_price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(id),
    FOREIGN KEY (product_id) REFERENCES products(id)
);

INSERT INTO customers (full_name, phone, address, customer_type) VALUES
('Nguyen Van A', '0901111111', 'Ha Noi', 'VIP'),
('Tran Thi B', '0902222222', 'HCM', 'Normal'),
('Le Van C', '0903333333', 'Da Nang', 'VIP'),
('Pham Thi D', '0904444444', 'Hue', 'Normal'),
('Hoang Van E', '0905555555', 'Can Tho', 'Normal'),
('Vu Thi F', '0906666666', 'Hai Phong', 'Normal'), 
('Do Van G', '0907777777', 'Nghe An', 'Normal');   
INSERT INTO products (product_name, category, price, stock) VALUES
('Laptop Dell', 'Electronics', 1500, 10),
('iPhone 14', 'Electronics', 1200, 5),
('Samsung TV', 'Electronics', 800, 0), 
('Banana', 'Food', 2, 100),
('Milk', 'Drink', 3, 50),
('Bread', 'Food', 1.5, 80),
('T-shirt', 'Clothing', 20, 40),
('Jeans', 'Clothing', 35, 30),
('Jacket', 'Clothing', 60, 20),
('Shoes', 'Clothing', 50, 25);

INSERT INTO orders (customer_id, order_date, status) VALUES
(1, '2026-04-01', 'completed'),
(2, '2026-04-02', 'completed'),
(3, '2026-04-03', 'cancelled'),
(4, '2026-04-04', 'completed'),
(5, '2026-04-05', 'completed');

INSERT INTO order_details (order_id, product_id, quantity, total_price) VALUES

(1, 1, 1, 1500),
(1, 4, 5, 10),
(1, 7, 2, 40),

(2, 2, 1, 1200),
(2, 5, 3, 9),

(3, 3, 1, 800),
(3, 6, 4, 6),

(4, 8, 1, 35),
(4, 9, 1, 60),
(4, 4, 10, 20),

(5, 10, 1, 50),
(5, 5, 2, 6);

update products
set stock = stock - 5
where id=1;


