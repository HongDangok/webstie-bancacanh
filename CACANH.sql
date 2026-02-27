-- Tạo SQL Login (chạy với quyền sysadmin)
USE master;
IF EXISTS (SELECT * FROM sys.server_principals WHERE name = 'cacanh_user')
    DROP LOGIN cacanh_user;
CREATE LOGIN cacanh_user WITH PASSWORD = 'Cacanh@2025';

-- Tạo database
DROP DATABASE IF EXISTS CACANH;
CREATE DATABASE CACANH COLLATE Vietnamese_CI_AS;
USE CACANH;

-- Tạo User và cấp quyền
CREATE USER cacanh_user FOR LOGIN cacanh_user;
ALTER ROLE db_owner ADD MEMBER cacanh_user;

-- Bảng Users
CREATE TABLE Users (
    id INT PRIMARY KEY IDENTITY(1,1),
    username NVARCHAR(50) UNIQUE NOT NULL,
    password NVARCHAR(100) NOT NULL,
    email NVARCHAR(100) UNIQUE NOT NULL,
    fullname NVARCHAR(100),
    phone NVARCHAR(10),
    address NVARCHAR(255),
    role NVARCHAR(20) CHECK (role IN ('USER', 'ADMIN', 'STAFF')) DEFAULT 'USER',
    active BIT DEFAULT 1,
    provider NVARCHAR(50),
    providerId NVARCHAR(255)
);

-- Bảng Categories
CREATE TABLE Categories (
    id INT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(100) UNIQUE NOT NULL
);

-- Bảng Products
CREATE TABLE Products (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    name NVARCHAR(255) NOT NULL,
    description NVARCHAR(500),
    category_id INT NOT NULL FOREIGN KEY REFERENCES Categories(id)
);

    -- Bảng ProductVariants (thể hiện giá, stock)
    CREATE TABLE ProductVariants (
        id BIGINT PRIMARY KEY IDENTITY(1,1),
        product_id BIGINT FOREIGN KEY REFERENCES Products(id),
        stock INT NOT NULL,
        price DECIMAL(18,2) NOT NULL
    );

-- Bảng ProductImages
CREATE TABLE ProductImages (
    id BIGINT PRIMARY KEY IDENTITY(1,1),
    product_id BIGINT FOREIGN KEY REFERENCES Products(id),
    variant_id BIGINT FOREIGN KEY REFERENCES ProductVariants(id),
    image_url NVARCHAR(255) NOT NULL
);

-- Bảng Orders
CREATE TABLE Orders (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,      
    fullname NVARCHAR(255) NOT NULL,         
    phone NVARCHAR(10) NOT NULL,                
    address NVARCHAR(255) NOT NULL,            
    payment_method NVARCHAR(50) NOT NULL,      
    total_price FLOAT NOT NULL,                 
    order_date DATETIME DEFAULT GETDATE(),
    status VARCHAR(255),
    user_id INT FOREIGN KEY REFERENCES Users(id)
);

-- Bảng OrderDetails
CREATE TABLE OrderDetails (
    id INT PRIMARY KEY IDENTITY(1,1),
    order_id BIGINT FOREIGN KEY REFERENCES Orders(id),
    variant_id BIGINT FOREIGN KEY REFERENCES ProductVariants(id),
    quantity INT NOT NULL,
    price DECIMAL(18,2) NOT NULL
);

-- Bảng Carts
CREATE TABLE Carts (
    id INT PRIMARY KEY IDENTITY(1,1),
    user_id INT FOREIGN KEY REFERENCES Users(id),
    created_at DATETIME DEFAULT GETDATE(),
    updated_at DATETIME DEFAULT GETDATE()
);

-- Bảng CartItems
CREATE TABLE CartItems (
    id BIGINT IDENTITY(1,1) PRIMARY KEY,
    cart_id INT FOREIGN KEY REFERENCES Carts(id),
    variant_id BIGINT FOREIGN KEY REFERENCES ProductVariants(id),
    quantity INT NOT NULL,
    price FLOAT NOT NULL,
    productName NVARCHAR(255) NOT NULL DEFAULT ''
);

-- Dữ liệu mẫu: Categories
INSERT INTO Categories (name) VALUES
(N'Cá neon'),
(N'Cá bảy màu'),
(N'Cá Betta'),
(N'Cá Koi'),
(N'Cá Phượng Hoàng');

-- Dữ liệu mẫu: Users
INSERT INTO Users (username, password, email, fullname, phone, address, role, active) VALUES
('admin', '$2a$10$Ik0iUEmXCrNQMrd9W.GnUOfRfRblOFsy.P39ep6J.Ukkgga5pyLlu', 'admin@example.com', 'Admin User', '0123456789', 'Hanoi, Vietnam', 'ADMIN', 1),
('staff1', '$2a$10$1jcmwNnbqe4Nk52yC8fPe.8xIemRZG2I/r97xxrtBjnx1WxxabgmC', 'staff1@example.com', 'Staff One', '0931234567', 'Hanoi, Vietnam', 'STAFF', 1);


