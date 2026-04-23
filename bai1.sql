Phân tích lỗi
Đoạn code gây lỗi:
UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9;
Vấn đề nằm ở chỗ: thiếu mệnh đề WHERE
UPDATE mà không có WHERE -> áp dụng cho TOÀN BỘ bảng
Nghĩa là:
Không phân biệt Electronics, Food, hay bất kỳ category nào
Tất cả 10.000 sản phẩm đều bị giảm giá 10%
Thực tập sinh hiểu đúng cú pháp, nhưng sai logic nghiệp vụ:
Yêu cầu: chỉ giảm giá Electronics
Code: giảm giá tất cả
Đây là lỗi business logic, không phải lỗi syntax

CREATE TABLE PRODUCTS (
	ProductID INT PRIMARY KEY,
	ProductName VARCHAR(100),
	Category VARCHAR(50),
	OriginalPrice DECIMAL(18,2)
);

INSERT INTO PRODUCTS (ProductID, ProductName, Category, OriginalPrice)
VALUE 
(1, 'iPhone15', 'Electronics', 20000000),
(2, 'Samsung Refrigerator', 'Electronics', 15000000),
(3, 'Water Spinach', 'Food', 10000),
(4, 'Filltered Fresh Milk 4', 'Food', 20000000);

UPDATE PRODUCTS
SET OriginalPrice = OriginalPrice * 0.9
WHERE Category = 'Electronics';