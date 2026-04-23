CREATE DATABASE hacker_lo;
USE hacker_lo;

CREATE TABLE Users(
    user_id VARCHAR(5) PRIMARY KEY NOT NULL,
    user_name VARCHAR(100) NOT NULL,
    user_email VARCHAR(100) NOT NULL UNIQUE,
    user_phone VARCHAR(15) NOT NULL UNIQUE
);

CREATE TABLE Products(
    product_id VARCHAR(5) PRIMARY KEY NOT NULL,
    product_name VARCHAR(150) NOT NULL,
    product_price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL
);

CREATE TABLE Orders(
    order_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    user_id VARCHAR(5) NOT NULL,
    order_date DATE NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    FOREIGN KEY(user_id) REFERENCES Users(user_id)
);

CREATE TABLE Order_Details(
    order_detail_id INT PRIMARY KEY NOT NULL AUTO_INCREMENT,
    order_id INT PRIMARY KEY NOT NULL,
    product_id VARCHAR(5) NOT NULL,
    quantity INT NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY(order_id) REFERENCES Orders(order_id) ON DELETE CASCADE ,
    FOREIGN KEY(product_id) REFERENCES Products(product_id)
);

INSERT INTO Users(user_id, user_name, user_email ,user_phone)
VALUES('U001', 'Nguyễn Văn An', 'an.nguyen@gmail.com', 0912345678),
      ('U002', 'Trần Thị Bích', 'bich.tran@gmail.com', 0923456789),
      ('U003', 'Lê Hoàng Minh', 'minh.le@gmail.com', 0934567890),
      ('U004', 'Phạm Thu Hà', 'ha.pham@gmail.com', 0945678901),
      ('U005', 'Võ Quốc Huy', 'huy.vo@gmail.com', 0956789012);
      
INSERT INTO Products(product_id, product_name, product_price, stock_quantity)
VALUES('P001', 'Áo thun nam', 199000, 50),
      ('P002', 'Quần jean nữ', 399000, 40),
      ('P003', 'Giày sneaker', 899000, 30),
      ('P004', 'Túi xách thời trang', 599000, 20),
      ('P005', 'Đồng hồ đeo tay', 1299000, 15);
      
INSERT INTO Orders(order_id, user_id, order_date, total_price, order_status)
VALUES(1, 'U001', '2025-03-01', 398000, 'Completed'),
      (2, 'U002', '2025-03-02', 899000, 'Completed'),
      (3, 'U003', '2025-03-03', 399000, 'Processing'),
      (4, 'U001', '2025-03-04', 2598000, 'Cancelled'),
      (5, 'U004', '2025-03-05', 1797000, 'Pending');
      
INSERT INTO Order_Details(order_detail_id, order_id, product_id, quantity, unit_price)
VALUES(1, 1, 'P001', 2, 199000),
      (2, 2, 'P003', 1, 899000),
      (3, 3, 'P002', 1, 399000),
      (4, 4, 'P005', 2, 1299000),
      (5, 5, 'P004', 3, 599000);
      
UPDATE Users
SET user_phone = 096532628
WHERE user_id = 'U003';

UPDATE Orders
SET order_status = 'Cancelled'
WHERE order_id = 3;

DELETE  FROM Orders
WHERE order_status = 'Cancelled' AND order_date < '2025-03-04';

SELECT order_id, order_date, order_status
FROM Orders
WHERE order_status = 'Completed' AND order_date  > '2025-03-01';

