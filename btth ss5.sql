-- Tạo database và sử dụng
CREATE DATABASE BTTH_ss5;
USE BTTH_ss5;

--------------------------------------------------------
-- 1. Tạo bảng KhachHang
--------------------------------------------------------
CREATE TABLE KhachHang (
    CustomerID INT PRIMARY KEY,
    HoTen VARCHAR(255),
    Email VARCHAR(255),
    NgayDangKy DATE,
    ThanhPho VARCHAR(100),
    TrangThai VARCHAR(50)     -- 'Hoạt động', 'Không hoạt động', 'Tiềm năng'
);

--------------------------------------------------------
-- 2. Chèn dữ liệu mẫu
--------------------------------------------------------
INSERT INTO KhachHang (CustomerID, HoTen, Email, NgayDangKy, ThanhPho, TrangThai) VALUES
(1, 'Nguyễn Văn An',  'an.nguyen@email.com',  '2023-01-15', 'Hồ Chí Minh', 'Hoạt động'),
(2, 'Trần Thị Ba',    'ba.tran@email.com',    '2023-02-20', 'Hà Nội', 'Hoạt động'),
(3, 'Lê Văn Cường',   'cuong.le@email.com',  '2023-02-25', 'Đà Nẵng', 'Không hoạt động'),
(4, 'Phạm Thị Dung',  'dung.pham@email.com', '2023-03-10', 'Hà Nội', 'Tiềm năng'),
(5, 'Hoàng Văn Em',   'em.hoang@email.com',  '2023-04-01', 'Hồ Chí Minh', 'Hoạt động');

INSERT INTO KhachHang (CustomerID, HoTen, Email, NgayDangKy, ThanhPho, TrangThai)
VALUES (6, 'Lý Thị Giang', 'giang.ly@email.com', '2023-05-20', 'Cần Thơ', 'Tiềm năng');

--------------------------------------------------------
-- 3. Truy vấn dữ liệu
--------------------------------------------------------

-- Lấy tên và email tất cả khách hàng
SELECT HoTen, Email
FROM KhachHang;

-- Các thành phố duy nhất có khách hàng
SELECT DISTINCT ThanhPho
FROM KhachHang;

-- Sắp xếp theo ngày đăng ký mới → cũ
SELECT *
FROM KhachHang
ORDER BY NgayDangKy DESC;

-- Lọc khách hàng ở Hà Nội
SELECT *
FROM KhachHang
WHERE ThanhPho = 'Hà Nội';

-- Lọc khách hàng ở Hồ Chí Minh và đang hoạt động
SELECT *
FROM KhachHang
WHERE ThanhPho = 'Hồ Chí Minh'
  AND TrangThai = 'Hoạt động';

--------------------------------------------------------
-- 4. Cập nhật + kiểm tra
--------------------------------------------------------

-- Cập nhật trạng thái khách hàng có ID = 3
UPDATE KhachHang
SET TrangThai = 'Đang hoạt động'
WHERE CustomerID = 3;

-- Kiểm tra kết quả cập nhật
SELECT CustomerID, HoTen, TrangThai
FROM KhachHang
WHERE CustomerID = 3;

--------------------------------------------------------
-- 5. Xóa khách hàng
--------------------------------------------------------
DELETE FROM KhachHang
WHERE CustomerID = 4;

-- Xem toàn bộ bảng sau khi xóa (sửa lỗi ORDER BY)
SELECT *
FROM KhachHang
ORDER BY CustomerID;
