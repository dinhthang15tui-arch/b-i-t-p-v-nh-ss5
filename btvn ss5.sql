-- TẠO DATABASE
CREATE DATABASE btvn_ss5;
USE btvn_ss5;

--------------------------------------------------------
-- 1. BẢNG KHÁCH HÀNG
--------------------------------------------------------
CREATE TABLE KhachHang (
    MaKH INT,
    HoTen VARCHAR(255),
    Email VARCHAR(255),
    SoDienThoai VARCHAR(15),
    NgayDangKy DATE
);

INSERT INTO KhachHang VALUES
(1, 'Nguyễn Văn An', 'an.nguyen@email.com', '0901234567', '2023-10-25'),
(2, 'Trần Thị Bình', 'binh.tran@email.com', '0912345678', '2023-10-26'),
(3, 'Lê Minh Cường', 'cuong.le@email.com', '0987654321', '2023-11-01'),
(4, 'Phạm Thị Dung', 'dung.pham@email.com', '0934567890', '2023-11-02'),
(5, 'Hoàng Văn Em', 'em.hoang@email.com', '0945678901', '2023-11-03');


--------------------------------------------------------
-- 2. BẢNG SÁCH
--------------------------------------------------------
CREATE TABLE Sach (
    MaSach VARCHAR(10),
    TenSach VARCHAR(255),
    TacGia VARCHAR(255),
    TheLoai VARCHAR(100),
    GiaBan INT
);

INSERT INTO Sach VALUES
('SGK01', 'Đắc Nhân Tâm', 'Dale Carnegie', 'Kỹ năng sống', 120000),
('SVK02', 'Nhà Giả Kim', 'Paulo Coelho', 'Văn học', 89000),
('STN03', 'Lược Sử Loài Người', 'Yuval Noah Harari', 'Lịch sử', 150000),
('SKD04', 'Tư Duy Nhanh và Chậm', 'Daniel Kahneman', 'Kinh doanh', 99000);


--------------------------------------------------------
-- 3. BẢNG ĐƠN HÀNG
--------------------------------------------------------
CREATE TABLE DonHang (
    MaDonHang INT,
    NgayDatHang DATE,
    TongGiaTri INT,
    ThanhPhoGiaoHang VARCHAR(100)
);

INSERT INTO DonHang VALUES
(101, '2023-10-15', 1500000, 'Hà Nội'),
(102, '2023-10-18', 800000, 'Đà Nẵng'),
(103, '2023-10-20', 2200000, 'TP. Hồ Chí Minh'),
(104, '2023-10-22', 750000, 'Hà Nội'),
(105, '2023-10-25', 3100000, 'TP. Hồ Chí Minh');

-- Truy vấn
SELECT * FROM DonHang WHERE TongGiaTri > 1000000;
SELECT * FROM DonHang WHERE ThanhPhoGiaoHang = 'TP. Hồ Chí Minh';
SELECT * FROM DonHang ORDER BY TongGiaTri DESC;
SELECT DISTINCT ThanhPhoGiaoHang FROM DonHang;


--------------------------------------------------------
-- 4. BẢNG NHÂN VIÊN
--------------------------------------------------------
CREATE TABLE NhanVien (
    MaNV VARCHAR(10),
    HoTen VARCHAR(255),
    PhongBan VARCHAR(100),
    ChucVu VARCHAR(100),
    NamSinh INT
);

INSERT INTO NhanVien VALUES
('NV01', 'Trần Văn Mạnh', 'Kinh doanh', 'Nhân viên', 1995),
('NV02', 'Lê Thị Hoa', 'Marketing', 'Trưởng phòng', 1990),
('NV03', 'Nguyễn Anh Dũng', 'Kinh doanh', 'Nhân viên', 1998),
('NV04', 'Phạm Thị Lan', 'Nhân sự', 'Chuyên viên', 1992),
('NV05', 'Hoàng Minh Tuấn', 'Kỹ thuật', 'Trưởng nhóm', 1991);

-- Truy vấn
SELECT * FROM NhanVien
WHERE PhongBan = 'Kinh doanh' AND NamSinh < 1996;

SELECT * FROM NhanVien
WHERE ChucVu IN ('Trưởng phòng', 'Trưởng nhóm');

SELECT * FROM NhanVien
WHERE PhongBan <> 'Kỹ thuật';

SELECT * FROM NhanVien
WHERE PhongBan = 'Marketing' AND ChucVu = 'Trưởng phòng';


--------------------------------------------------------
-- 5. KHÁCH HÀNG THÂN THIẾT
--------------------------------------------------------
CREATE TABLE KhachHangThanThiet (
    MaKH INT,
    HoTen VARCHAR(255),
    ThanhPho VARCHAR(100),
    TongChiTieu INT,
    SoDonHang INT,
    LanCuoiMuaHang DATE
);

INSERT INTO KhachHangThanThiet VALUES
(1, 'Nguyễn Thị Mai', 'Hà Nội', 15000000, 12, '2023-10-28'),
(2, 'Trần Văn Nam', 'TP. Hồ Chí Minh', 25000000, 20, '2023-10-15'),
(3, 'Lê Minh Anh', 'Hà Nội', 3000000, 2, '2023-10-05'),
(4, 'Phạm Hồng Nhung', 'Đà Nẵng', 8000000, 8, '2023-05-20'),
(5, 'Hoàng Tuấn Kiệt', 'Hà Nội', 18000000, 15, '2023-09-30'),
(6, 'Vũ Bích Phương', 'TP. Hồ Chí Minh', 4500000, 3, '2023-04-11');

-- Truy vấn
SELECT *
FROM KhachHangThanThiet
WHERE TongChiTieu > 10000000 AND SoDonHang >= 10
ORDER BY TongChiTieu DESC;

SELECT *
FROM KhachHangThanThiet
WHERE ThanhPho = 'Hà Nội' AND SoDonHang < 5 AND TongChiTieu > 2000000;

SELECT * FROM KhachHangThanThiet
WHERE LanCuoiMuaHang < '2023-09-01';

UPDATE KhachHangThanThiet
SET ThanhPho = 'Khách hàng cũ'
WHERE LanCuoiMuaHang < '2023-09-01';


--------------------------------------------------------
-- 6. SẢN PHẨM
--------------------------------------------------------
SET SQL_SAFE_UPDATES = 0;

CREATE TABLE SanPham (
    MaSP VARCHAR(10) PRIMARY KEY,
    TenSP VARCHAR(255),
    DanhMuc VARCHAR(100),
    SoLuongTon INT,
    NhaCungCap VARCHAR(100),
    NgayNhapKho DATE,
    TrangThai VARCHAR(50)
);

INSERT INTO SanPham VALUES
('DB001', 'Nồi chiên không dầu', 'Đồ bếp', 25, 'Sunhouse Group', '2023-03-15', 'Bán chạy'),
('DD002', 'Máy sấy tóc', 'Điện gia dụng', 50, 'Philips VN', '2023-09-05', 'Hàng mới'),
('DB003', 'Bộ dao làm bếp', 'Đồ bếp', 15, 'Elmich', '2023-02-20', 'Bán chạy'),
('TT004', 'Bàn nén hơi nước', 'Thiết bị tiện ích', 30, 'Philips VN', '2023-08-10', 'Bán chạy'),
('DB005', 'Máy xay sinh tố', 'Đồ bếp', 8, 'Sunhouse Group', '2023-04-01', 'Tồn kho');

UPDATE SanPham
SET NhaCungCap = 'Tập đoàn Sunhouse'
WHERE NhaCungCap = 'Sunhouse Group';

SELECT * FROM SanPham
WHERE DanhMuc = 'Đồ bếp' AND NgayNhapKho < '2023-05-01';

UPDATE SanPham
SET TrangThai = 'Xả hàng tồn kho'
WHERE DanhMuc = 'Đồ bếp'
  AND NgayNhapKho < '2023-05-01';

SELECT *
FROM SanPham
WHERE TrangThai = 'Xả hàng tồn kho' OR SoLuongTon < 10
ORDER BY SoLuongTon ASC;


--------------------------------------------------------
-- 7. THANH TOÁN
--------------------------------------------------------
CREATE TABLE ThanhToan (
    MaThanhToan INT PRIMARY KEY AUTO_INCREMENT,
    MaKhachHang INT,
    MaNhanVien INT,
    SoTien DECIMAL(10,2),
    NgayThanhToan DATE
);

INSERT INTO ThanhToan (MaKhachHang, MaNhanVien, SoTien, NgayThanhToan) VALUES
(1, 1, 15.00, '2005-08-02'),
(2, 2, 5.00, '2005-08-03'),
(3, 1, 12.00, '2005-08-05'),
(4, 3, 20.00, '2005-08-10'),
(5, 1, 0.00, '2005-08-12'),
(6, 3, 0.00, '2005-08-15'),
(7, 2, 8.00, '2005-08-18'),
(8, 1, 25.00, '2005-08-20');

SELECT MaKhachHang AS 'Mã khách hàng', SoTien AS 'Số tiền', NgayThanhToan AS 'Ngày thanh toán'
FROM ThanhToan
WHERE NgayThanhToan > '2005-08-01' AND SoTien > 9.00
ORDER BY SoTien DESC;

SELECT MaThanhToan AS 'Mã giao dịch', MaKhachHang, MaNhanVien, SoTien
FROM ThanhToan
WHERE SoTien = 0 OR (MaNhanVien IN (1,3) AND SoTien > 10)
ORDER BY MaKhachHang ASC;


--------------------------------------------------------
-- 8. BẢNG ANNAHILL
--------------------------------------------------------
CREATE TABLE ANNAHILL (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    store_id INT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    address_id INT,
    active TINYINT(1) DEFAULT 1,
    create_date DATETIME DEFAULT NOW(),
    last_update DATETIME DEFAULT NOW()
);

INSERT INTO ANNAHILL (store_id, first_name, last_name, email, address_id) VALUES
(1, 'JENNIFER', 'SMITH', 'JENNIFER.SMITH@sakilacustomer.org', 1),
(1, 'JENNIFER', 'LEE', 'JENNIFER.LEE@sakilacustomer.org', 2),
(2, 'DAVID', 'BROWN', 'DAVID.BROWN@sakilacustomer.org', 3),
(2, 'ANNA', 'HILL', 'ANNA.HILL@sakilacustomer.org', 5),
(2, 'MICHAEL', 'WHITE', 'MICHAEL.WHITE@sakilacustomer.org', 4),
(1, 'EMILY', 'CLARK', 'EMILY.CLARK@sakilacustomer.org', 6),
(1, 'MARK', 'JOHNSON', 'MARK.JOHNSON@sakilacustomer.org', 7);

-- Thêm ANNA HILL mới bằng biến
SET @ho = 'ANNA';
SET @ten = 'HILL';
SET @emailMoi = CONCAT(@ho, '.', @ten, '@sakilacustomer.org');

INSERT INTO ANNAHILL (store_id, first_name, last_name, email, address_id, active, create_date, last_update)
VALUES (2, @ho, @ten, @emailMoi, 5, 1, NOW(), NOW());

SELECT * FROM ANNAHILL WHERE email = @emailMoi;

-- Update email của JENNIFER
UPDATE ANNAHILL
SET email = REPLACE(email, '@sakilacustomer.org', '@sakilacustomer.com'),
    last_update = NOW()
WHERE first_name = 'JENNIFER';

SELECT customer_id, first_name, email FROM ANNAHILL WHERE first_name = 'JENNIFER';

-- Vô hiệu hoá khách hàng
UPDATE ANNAHILL
SET active = 0, last_update = NOW()
WHERE customer_id = 25;

SELECT customer_id, first_name, last_name, active 
FROM ANNAHILL 
WHERE customer_id = 25;


--------------------------------------------------------
-- 9. BẢNG PHIM
--------------------------------------------------------
CREATE TABLE Phim (
    film_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255),
    rating VARCHAR(10),
    length INT,
    rental_rate DECIMAL(5,2),
    original_rental_rate DECIMAL(5,2),
    last_update DATETIME
);

INSERT INTO Phim (title, rating, length, rental_rate, last_update) VALUES
('Bộ phim A', 'PG', 120, 3.50, NOW()),
('Bộ phim B', 'G', 130, 4.00, NOW()),
('Bộ phim C', 'PG-13', 110, 3.00, NOW()),
('Bộ phim D', 'R', 95, 2.50, NOW()),
('Bộ phim E', 'PG', 105, 2.99, NOW()),
('Bộ phim F', 'G', 150, 3.50, NOW()),
('Bộ phim G', 'PG', 90, 3.00, NOW());

-- Lọc phim
SELECT film_id, title, rating, length, rental_rate
FROM Phim
WHERE rating IN ('PG','G')
  AND length > 100
  AND rental_rate >= 2.99
ORDER BY rental_rate DESC;

-- Lưu giá gốc
UPDATE Phim
SET original_rental_rate = rental_rate
WHERE rating IN ('PG','G')
  AND length > 100
  AND rental_rate >= 2.99;

-- Giảm giá 50%
UPDATE Phim
SET rental_rate = rental_rate / 2,
    last_update = NOW()
WHERE rating IN ('PG','G')
  AND length > 100
  AND original_rental_rate IS NOT NULL;

SELECT film_id, title, rating, length, original_rental_rate, rental_rate
FROM Phim
ORDER BY rental_rate DESC;
