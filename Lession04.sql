CREATE TABLE Pharmacy_Inventory ( 
Inventory_ID INT AUTO_INCREMENT PRIMARY KEY, 
Drug_Name VARCHAR ( 255) , 
Batch_Number VARCHAR(50) , 
Expiry_Date DATE, 
Quantity INT DEFAULT 0,
INDEX (Drug_Name),
INDEX (Expiry_Date)
);

/*
So sánh : 
- 2 Index đơn độc lập :MySQL thường chỉ chọn 1 index tối ưu nhất cho một câu truy vấn cụ thể khi tìm theo cả tên lẫn 
hạn sử dụng thì nó sẽ. quét index đầu tiên và lọc thủ công ở điều kiện thứ 2
- 1 Composite Index : câu lệnh WHERE chứa cả hai trường này theo đúng thứ tự từ trái qua phải nhanh 
hơn pp 2 Index đơn độc lập
*/
EXPLAIN analyze
SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date > '2025-01-01';
/*
Khi bạn dùng LIKE '%keyword%' (có dấu % ở đầu), database không thể biết chuỗi bắt đầu bằng ký tự nào.
Dùng LIKE 'keyword%'(bỏ dấu % ở đầu).Lúc này Index vẫn hoạt động vì nó tìm kiếm theo tiền tố.
*/