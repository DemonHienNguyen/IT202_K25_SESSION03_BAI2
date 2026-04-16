-- Nguyên nhân: là do nhân viên IT đố khi cập nhập thiếu WHERE pử phần UPDATE 
-- => Dẫn đến tất cả các sản phẩm đều xuống giá 10%
-- Trong khi bên Phòng Marketting yêu cầu "Giảm 10% cho tất cả sản phẩm thuộc ngành hàng Điện tử"
SET SQL_SAFE_UPDATES = 0;
-- THỰC THI
-- BAN ĐẦU
CREATE DATABASE `Bai01`;
USE `Bai01`;
CREATE TABLE `PRODUCTS`(
	`ProductID` INT PRIMARY KEY,
    `ProductName` VARCHAR(100),
    `Category` VARCHAR(50),
    `OriginalPrice` DECIMAL(18, 2)
);

INSERT INTO `PRODUCTS`
VALUES
(1, 'IPhone 15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filterd Fresh Milk 4', 'Food', 28000);

UPDATE `PRODUCTS`
SET `OriginalPrice` = `OriginalPrice` * 0.9;

-- SỬA

UPDATE `PRODUCTS`
SET `OriginalPrice` = `OriginalPrice` * 0.9
WHERE `Category` = 'Electronics';