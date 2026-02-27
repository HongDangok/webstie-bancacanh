# E-COMMERCEWEBSITE

Project in school

## 🚀 HƯỚNG DẪN CHẠY ỨNG DỤNG

### Bước 1: Cấu hình SQL Server

#### 1.1. Bật TCP/IP Protocol

1. Mở **SQL Server Configuration Manager**
   - Nhấn `Windows + R` → gõ: `SQLServerManager16.msc` (hoặc SQLServerManager15.msc)
2. Mở rộng **SQL Server Network Configuration** → **Protocols for MSSQLSERVER**
3. Chuột phải **TCP/IP** → chọn **Enable**
4. Chuột phải **TCP/IP** → **Properties** → tab **IP Addresses**
5. Kéo xuống **IPALL** → kiểm tra **TCP Port = 1433**

#### 1.2. Bật Mixed Mode Authentication

1. Mở **SQL Server Management Studio (SSMS)**
2. Chuột phải **tên server** → **Properties**
3. Chọn **Security** → **SQL Server and Windows Authentication mode**
4. Click **OK** → **Restart SQL Server service**

#### 1.3. Tạo Database và User

```sql
-- Mở SSMS và chạy file LENUP.sql để tạo database và bảng
-- Hoặc chạy lệnh sau:

-- Tạo SQL Login
USE master;
CREATE LOGIN lenup_user WITH PASSWORD = 'Lenup@2025';

-- Cấp quyền trên database LENUP
USE LENUP;
CREATE USER lenup_user FOR LOGIN lenup_user;
ALTER ROLE db_owner ADD MEMBER lenup_user;
```

### Bước 2: Cấu hình Application

#### 2.1. Kiểm tra file `ASM/src/main/resources/application.properties`:

```properties
# DATABASE CONFIGURATION
spring.datasource.url=jdbc:sqlserver://localhost:1433;databaseName=LENUP;encrypt=true;trustServerCertificate=true
spring.datasource.username=lenup_user
spring.datasource.password=Lenup@2025
spring.datasource.driver-class-name=com.microsoft.sqlserver.jdbc.SQLServerDriver

# HIBERNATE CONFIGURATION
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.SQLServerDialect
spring.jpa.hibernate.ddl-auto=none
spring.jpa.show-sql=true
```

#### 2.2. Cấu hình OAuth2 (Tùy chọn)

Để sử dụng đăng nhập Google/Facebook, cập nhật:

```properties
# GOOGLE OAUTH2

# FACEBOOK OAUTH2
spring.security.oauth2.client.registration.facebook.client-id=YOUR_FACEBOOK_CLIENT_ID
spring.security.oauth2.client.registration.facebook.client-secret=YOUR_FACEBOOK_CLIENT_SECRET
```

### Bước 3: Chạy ứng dụng

```bash
cd ASM
mvn spring-boot:run
```

**Truy cập:** http://localhost:8080/home

---

## 👤 TÀI KHOẢN ĐĂNG NHẬP

### ADMIN

- **Username:** `admin`
- **Password:** `123456`
- **Quyền:** Quản lý toàn bộ hệ thống

### STAFF

- **Username:** `staff1`
- **Password:** `password123`
- **Quyền:** Quản lý đơn hàng, sản phẩm

---

## 🔧 KIỂM TRA KẾT NỐI

### Kiểm tra SQL Server:

```powershell
# Kiểm tra service
Get-Service -Name "MSSQL*"

# Kiểm tra port 1433
netstat -ano | findstr :1433

# Test kết nối
sqlcmd -S localhost -U lenup_user -P Lenup@2025 -Q "SELECT DB_NAME()"
```

### Kiểm tra ứng dụng:

```powershell
# Kiểm tra port 8080
netstat -ano | findstr :8080

# Test Spring Boot
cd ASM
mvn test -Dtest=DatabaseConnectionTest
```

---

## 📋 YÊU CẦU HỆ THỐNG

- **Java:** JDK 21
- **Database:** SQL Server 2019/2022
- **IDE:** Spring Tool Suite (STS) hoặc IntelliJ IDEA
- **Maven:** 3.6+

---

## 🛠️ TROUBLESHOOTING

### Lỗi "Login failed for user 'lenup_user'"

- Kiểm tra SQL Server đã bật Mixed Mode chưa
- Restart SQL Server service
- Kiểm tra user đã được tạo đúng chưa

### Lỗi "TCP/IP connection failed"

- Bật TCP/IP trong SQL Server Configuration Manager
- Kiểm tra firewall
- Restart SQL Server service

### Lỗi "Port 8080 already in use"

- Tìm process đang dùng port 8080: `netstat -ano | findstr :8080`
- Kill process: `taskkill /PID <PID> /F`
- Hoặc đổi port trong application.properties: `server.port=8081`

---

## 📚 TÀI LIỆU THAM KHẢO

- `LENUP.sql` - Schema database
- `HuongDanSuDung.txt` - Hướng dẫn chi tiết
- `THONG_TIN_KET_NOI_DATABASE.md` - Thông tin cấu hình database

---

**Chúc bạn phát triển thành công! 🎉**
