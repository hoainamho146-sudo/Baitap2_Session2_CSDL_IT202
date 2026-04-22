CREATE DATABASE customer_db;

USE customer_db;

CREATE TABLE Customers (
	CustomerID INT PRIMARY KEY,
    FullName VARCHAR(100),
	Email VARCHAR(100),
    Age INT
);

ALTER TABLE Customers
MODIFY CustomerID INT AUTO_INCREMENT;

ALTER TABLE Customers
MODIFY FullName VARCHAR(100) NOT NULL;

ALTER TABLE Customers
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE Customers
MODIFY Age INT NOT NULL;

ALTER TABLE Customers
ADD CONSTRAINT chk_age CHECK (Age >= 0);

ALTER TABLE Customers
ADD CONSTRAINT chk_email CHECK (Email LIKE '%@%.%');

-- Thiếu NOT NULL cho Email, FullName, Age → cho phép dữ liệu rỗng → lỗi khi xử lý
-- Thiếu AUTO_INCREMENT cho CustomerID → phải nhập tay → dễ trùng khóa, lỗi dữ liệu
-- Thiếu CHECK cho Age → cho phép tuổi âm hoặc không hợp lệ
-- Thiếu ràng buộc định dạng Email → có thể nhập sai (không có @) → hệ thống lỗi khi dùng