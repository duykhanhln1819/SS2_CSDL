-- Phân tích

-- 🔹 Bảng CUSTOMERS (bảng cha)
-- Cột:
-- CustomerID → INT → Primary Key
-- Name → VARCHAR → NOT NULL
-- Email → VARCHAR → UNIQUE
-- Age → INT

-- Ràng buộc:
-- PK: CustomerID
-- UNIQUE: Email
-- CHECK: Age từ 0 → 120
-- 🔹 Bảng ORDERS (bảng con)

-- Cột:
-- OrderID → INT → Primary Key
-- OrderDate → DATE → mặc định ngày hiện tại
-- TotalAmount → DECIMAL → ≥ 0
-- CustomerID → INT → Foreign Key

-- Ràng buộc:
-- PK: OrderID
-- DEFAULT: OrderDate = CURRENT_DATE
-- CHECK: TotalAmount >= 0
-- FK: CustomerID → tham chiếu CUSTOMERS
-- NOT NULL:
-- CustomerID
-- TotalAmount

CREATE DATABASE order_management;
USE order_management;
CREATE TABLE CUSTOMERS (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Age INT,
    CONSTRAINT CK_Age CHECK (Age >= 0 AND Age <= 120)
);
CREATE TABLE ORDERS (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    
    OrderDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    TotalAmount DECIMAL(10,2) NOT NULL,
    CustomerID INT NOT NULL,

    CONSTRAINT CK_TotalAmount CHECK (TotalAmount >= 0),

    CONSTRAINT FK_Customer_Order 
    FOREIGN KEY (CustomerID) 
    REFERENCES CUSTOMERS(CustomerID)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);