-- giải pháp 1 
SELECT * FROM Orders
WHERE reason = 'KHACH_HUY' OR reason = 'QUAN_DONG_CUA' OR reason = 'KHONG_CO_TAI_XE' OR reason = 'BOM_HANG';

-- giải pháp 2 
SELECT * FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE','BOM_HANG');

-- | Tiêu chí                     | OR nhiều điều kiện                                    | IN (...)                                   |
-- | ---------------------------- | ----------------------------------------------------- | -------------------------------------------|
-- | Code sạch                    | Dài, khó đọc khi nhiều giá trị                        | Ngắn gọn, dễ đọc                           |
-- | Mở rộng (20+ nguyên nhân)    | Rất rối, dễ sai                                       | Chỉ thêm vào list                          |
-- | Hiệu năng SQL Engine         | Có thể tối ưu tương đương nhưng parse phức tạp hơn    | Engine tối ưu tốt hơn cho set-based filter |

-- giải pháp tốt nhất

SELECT * FROM Orders
WHERE reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG'); 

-- Xử lý mảng rỗng từ backend
SELECT * FROM Orders
WHERE 1 = 0;
-- không lỗi syntax
-- luôn trả về rỗng 

