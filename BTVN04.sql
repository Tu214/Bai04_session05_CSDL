CREATE DATABASE  session05_sql;
USE session05_sql;

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    total_amount DECIMAL(10, 2),
    reason VARCHAR(50)
);

INSERT INTO Orders (customer_name, total_amount, reason, created_at) VALUES 
('Trần Thị B', 85000, 'KHACH_HUY'),
('Lê Văn C', 210000, 'QUAN_DONG_CUA'),
('Hoàng An E', 120000, 'KHONG_CO_TAI_XE'),
('Đặng Văn F', 300000, 'BOM_HANG');

/* 
GIẢI PHÁP 1: SỬ DỤNG TOÁN TỬ '=' KẾT HỢP 'OR'
- Mức độ code sạch: Thấp. Phải lặp lại tên cột 'reason' nhiều lần khiến câu lệnh dài dòng.
- Khả năng mở rộng: Khó. Nếu cần lọc 20 nguyên nhân, code sẽ rất rối và dễ gõ nhầm tên cột.
- Hiệu năng: Trung bình. SQL Engine phải kiểm tra từng điều kiện đơn lẻ một cách tuần tự.
*/

/*
GIẢI PHÁP 2: SỬ DỤNG TOÁN TỬ TẬP HỢP 'IN' (GIẢI PHÁP TỐT NHẤT)
- Mức độ code sạch: Cao. Ngắn gọn, dễ đọc như ngôn ngữ nói, gom nhóm rõ ràng.
- Khả năng mở rộng: Rất dễ. Chỉ cần thêm từ khóa vào danh sách trong ngoặc ().
- Hiệu năng: Tốt. SQL tối ưu hóa việc tìm kiếm trong tập hợp.
*/

/* 
	CHỐT GIẢI PHÁP TỐT NHẤT:
	Sử dụng IN để code sạch, dễ thêm bớt lý do sau này và giúp Database chạy nhanh hơn.
*/

SELECT order_id, customer_name, reason
FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

/*
Trả lời câu hỏi: Xử lý bẫy mảng rỗng ở Backend
Trả lời:
Khi mảng rỗng, câu lệnh SQL sẽ bị lỗi Syntax tại đoạn IN ().
Để chặn bẫy này, ta thực hiện logic ở tầng Backend (trước khi câu lệnh SQL được hình thành) như sau:
- Kiểm tra tính hợp lệ (Validation): Luôn kiểm tra mảng đầu vào bằng câu lệnh if.
-Logic chặn:
	- IF (reasonArray.isEmpty()): Không thực hiện truy vấn Database. Thay vào đó, trả về ngay một mảng kết quả rỗng [] cho phía Client.
	- Tại sao làm vậy? Vì không có lý do nào được chọn thì chắc chắn kết quả tìm kiếm phải là rỗng. 
	  Việc trả về ngay lập tức giúp tránh lỗi Syntax SQL và tiết kiệm tài nguyên hệ thống (không tốn công mở kết nối tới database vô ích).
	- ELSE: Nếu mảng có dữ liệu, lúc này mới bắt đầu ghép mảng vào câu SQL để chạy.
*/