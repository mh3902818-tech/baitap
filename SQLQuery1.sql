-- Tạo cơ sở dữ liệu mới
CREATE DATABASE QLSinhVien_DayDu
GO
USE QLSinhVien_DayDu
GO

-- 1. Bảng Khoa
CREATE TABLE Khoa (
    MaKhoa VARCHAR(10) PRIMARY KEY,
    TenKhoa NVARCHAR(100) NOT NULL
)
GO

-- 2. Bảng SinhVien
CREATE TABLE SinhVien (
    MaSV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    MaKhoa VARCHAR(10) FOREIGN KEY REFERENCES Khoa(MaKhoa)
)
GO

-- 3. Bảng MonHoc
CREATE TABLE MonHoc (
    MaMH VARCHAR(10) PRIMARY KEY,
    TenMH NVARCHAR(100) NOT NULL
)
GO

-- Thêm dữ liệu mẫu
INSERT INTO Khoa (MaKhoa, TenKhoa) VALUES ('CNTT', N'Công nghệ Thông tin'), ('KT', N'Kinh tế');
INSERT INTO SinhVien (MaSV, HoTen, MaKhoa) VALUES ('SV01', N'Nguyễn Văn An', 'CNTT'), ('SV02', N'Trần Thị Bình', 'KT');
INSERT INTO MonHoc (MaMH, TenMH) VALUES ('CSDL', N'Cơ sở dữ liệu'), ('VB', N'Lập trình Visual Basic');
GO