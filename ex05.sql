/* 1. BẪY DỮ LIỆU LOGIC (NOT IN vs NULL):
   - Về mặt toán học: Phép so sánh 'NOT IN' thực chất là một chuỗi các phép đối chiếu nối với nhau bằng toán tử AND.
     Ví dụ: room_id NOT IN (1, 2, NULL) tương đương với:
     (room_id != 1) AND (room_id != 2) AND (room_id != NULL).
   - "Thảm họa": Trong SQL, bất kỳ phép so sánh nào với NULL (như != NULL) đều trả về kết quả là UNKNOWN (không xác định). 
     Theo logic ba trị (3-valued logic), chỉ cần một vế là UNKNOWN thì toàn bộ biểu thức AND sẽ không bao giờ trả về TRUE.
   - Kết quả: Hệ thống sẽ không tìm thấy bất kỳ dòng nào thỏa mãn, dẫn đến danh sách trống dù thực tế có rất nhiều phòng chết.

   2. THIẾT KẾ GIẢI PHÁP AN TOÀN:
   - Cách 1 (Sửa Subquery): Thêm điều kiện 'WHERE room_id IS NOT NULL' vào trong câu lệnh SELECT của NOT IN.
   - Cách 2 (LEFT JOIN + IS NULL): Đây là giải pháp "vàng". Ta ép bảng Rooms khớp với Bookings. 
     Những phòng nào không có đơn đặt sẽ có các cột của bảng Bookings mang giá trị NULL. 
     Ta chỉ cần lọc lấy những dòng mà cột ID bên bảng Bookings là NULL.

   3. CODE HOÀN CHỈNH (Sử dụng LEFT JOIN - Tối ưu nhất):
*/

SELECT 
    r.room_id, 
    r.room_name
FROM 
    Rooms r
LEFT JOIN 
    Bookings b ON r.room_id = b.room_id
WHERE 
    -- Lọc những phòng hoàn toàn không có tương ứng bên bảng Bookings
    b.room_id IS NULL;

/* Ghi chú: Giải pháp LEFT JOIN này an toàn tuyệt đối trước các giá trị NULL 
và thường có hiệu năng tốt hơn NOT IN trên các hệ quản trị cơ sở dữ liệu hiện đại.
*/