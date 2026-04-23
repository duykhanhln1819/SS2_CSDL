-- Email – thiếu NOT NULL
-- → Có khách không có email → hệ thống gửi mail bị crash 
-- Email – thiếu UNIQUE
-- → Trùng email → gửi lặp / sai dữ liệu 
-- Email – thiếu CHECK format
-- → Nhập email rác → gửi thất bại 
--  Age – thiếu CHECK
-- → Có thể nhập -5 → sai logic thực tế
-- NOT NULL cho Email
CREATE DATABASE ten_database_cua_ban;
USE ten_database_cua_ban;
ALTER TABLE CUSTOMERS
MODIFY Email VARCHAR(100) NOT NULL;

ALTER TABLE CUSTOMERS
ADD CONSTRAINT UQ_Email UNIQUE (Email);

ALTER TABLE CUSTOMERS
ADD CONSTRAINT CK_Email
CHECK (Email LIKE '%_@_%._%');

ALTER TABLE CUSTOMERS
ADD CONSTRAINT CK_Age
CHECK (Age >= 0 AND Age <= 120);
