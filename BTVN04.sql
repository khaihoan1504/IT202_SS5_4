-- 1. Đề xuất Đa giải pháp
-- GP1: SD = và OR
SELECT * FROM Orders
WHERE cancel_reason = 'KHACH_HUY' 
   OR cancel_reason = 'QUAN_DONG_CUA' 
   OR cancel_reason = 'KHONG_CO_TAI_XE' 
   OR cancel_reason = 'BOM_HANG';
-- GP2: SD toán tử tập hợp IN
SELECT * FROM Orders
WHERE cancel_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');

-- 2.So sánh
-- Mức độ code: GP1 rườm rà, phải viết lại tên cột nhiều lần, GP2: gọn gàng trực quan, dễ hiểu
-- Khả năng mở rộng: GP1 Kém vì nếu lọc 20 thì câu lệnh sẽ rất dài 
-- Hiệu năng: GP1: phải phân tích từng dòng đk, GP2 tối ưu hơn vì danh sách dễ viết tránh sai sót

-- 3. Xử lý bẫy và Chốt code
-- Xử lý bẫy code: Kiểm tra độ dài của mảng
-- Chốt code: GP2

-- Lấy toàn bộ đơn hàng không thành công theo danh sách lý do cụ thể
SELECT 
    order_id, 
    customer_name, 
    cancel_reason, 
    created_at
FROM Orders
WHERE cancel_reason IN (
    'KHACH_HUY', 
    'QUAN_DONG_CUA', 
    'KHONG_CO_TAI_XE', 
    'BOM_HANG'
)
ORDER BY created_at DESC;