# 🏛️ HỆ THỐNG QUẢN LÝ THƯ VIỆN SOA

## 📖 Mô tả dự án

Hệ thống quản lý thư viện được xây dựng theo kiến trúc **Service-Oriented Architecture (SOA)** với **Django Backend**, **React Frontend**, và **API Gateway**. Hệ thống bao gồm 4 service độc lập với database MySQL chung.

## 🏗️ Kiến trúc SOA

```
Frontend (React) → API Gateway (8000) → :
                                       ├── User Service (8001)
                                       ├── Book Service (8002)  
                                       └── Borrow Service (8003)
                           ↓
                    MySQL Database (library_soa_db)
```

### 📁 Cấu trúc Project

```
📦 ProductManagement/
├── 🗂️ library_soa/                 # Backend SOA Services
│   ├── 🌐 api_gateway/               # API Gateway - Port 8000
│   ├── 👤 user_service/              # User Management - Port 8001 
│   ├── 📚 book_service/              # Book Management - Port 8002
│   ├── 📋 borrow_service/            # Borrow Logic - Port 8003
│   └── 🔧 shared/                   # Common utilities
├── 🌐 library_frontend/             # React Frontend - Port 3000
│   ├── 📱 public/                   # Static assets
│   ├── 🔧 src/                      # React source code
│   │   ├── 📄 components/            # UI components
│   │   ├── 📋 pages/                # Application pages  
│   │   ├── 🔌 services/             # API clients
│   │   ├── 🎯 context/              # React Context (Auth)
│   │   └── 🛠️ utils/                # Helper functions
│   └── 📋 package.json              # Frontend dependencies
├── 📋 requirements.txt              # Backend dependencies
├── 🚀 start_services.ps1            # Start all backend services
├── 🌐 start_web.ps1                 # Start frontend dev server
├── 🗃️ database_setup.sql           # Database schema & sample data
├── 🔗 Library_SOA_3Services.postman_collection.json # API testing
├── 📖 README.md                     # This documentation
└── 📖 STARTUP_GUIDE.md              # Quick start guide
```

## 🎯 Các Service & Features

### 🌐 API Gateway (Port 8000)
- **Chức năng**: Single entry point, request routing, error handling
- **Routes**:
  - `/api/users/*` → User Service (8001)
  - `/api/books/*` → Book Service (8002)  
  - `/api/borrows/*` → Borrow Service (8003)
- **Features**: JWT forwarding, service discovery, fault tolerance

### 👤 User Service (Port 8001)
- **Chức năng**: User management, authentication, authorization
- **Database**: `users` table
- **Key APIs**:
  - `POST /api/users/register/` - User registration
  - `POST /api/users/login/` - JWT authentication
  - `GET /api/users/profile/` - User profile
  - `GET /api/users/list/` - Admin: User management

### 📚 Book Service (Port 8002)  
- **Chức năng**: Book catalog management, inventory tracking
- **Database**: `books` table
- **Key APIs**:
  - `GET /api/books/` - Book list with search & filter
  - `POST /api/books/create/` - Add new book (admin)
  - `PUT /api/books/{id}/update/` - Update book (admin)
  - `DELETE /api/books/{id}/delete/` - Delete book (admin)

### 📋 Borrow Service (Port 8003)
- **Chức năng**: Borrowing logic, return processing, history tracking  
- **Database**: `borrow_records` table
- **Key APIs**:
  - `POST /api/borrows/borrow/` - Borrow book
  - `POST /api/borrows/{id}/return/` - Return book
  - `GET /api/borrows/history/` - User borrow history
  - `GET /api/borrows/all-records/` - Admin: All borrow records

### 🌐 Frontend React App (Port 3000)
- **Tech Stack**: React 19.2.0, Material-UI 7.3.4, Axios, React Router
- **Authentication**: JWT-based with role-based access control
- **Features**:
  - 🏠 **Dashboard** - Statistics & quick actions
  - 👤 **Login/Register** - User authentication 
  - 📚 **Book Library** - Browse & search books
  - 📖 **My Borrows** - Personal borrow management
  - 👑 **Admin Panel** - User & book management (admin only)

#### 🎨 UI Features:
- ✨ **Material Design 3** - Modern, responsive interface
- 🔐 **Role-based Navigation** - Admin vs Reader views
- 🔍 **Advanced Search** - Filter books by title, author, category
- 📊 **Real-time Statistics** - Dashboard with live data
- 📱 **Mobile Responsive** - Works on all devices
- 🌙 **Theme Support** - Light/Dark mode ready

## � Quick Start

### 📋 Yêu cầu hệ thống
- **Python 3.8+** với pip
- **MySQL 5.7+** 
- **Node.js 16+** với npm
- **Windows PowerShell** (cho scripts)

### ⚡ Khởi động nhanh

#### 1️⃣ **Backend (SOA Services)**
```powershell
# Chạy tất cả backend services
.\start_services.ps1

# Services sẽ chạy trên:
# - API Gateway:    http://127.0.0.1:8000
# - User Service:   http://127.0.0.1:8001  
# - Book Service:   http://127.0.0.1:8002
# - Borrow Service: http://127.0.0.1:8003
```

#### 2️⃣ **Frontend (React)**
```powershell
# Chạy frontend development server
cd library_frontend
npm start

# Frontend sẽ chạy trên: http://localhost:3000
```

#### 3️⃣ **Access Application**
- **🌐 Frontend:** http://localhost:3000
- **🔗 API Gateway:** http://127.0.0.1:8000
- **📚 API Docs:** Import `Library_SOA_3Services.postman_collection.json` vào Postman

### 📊 Default Accounts
```
👑 Admin Account:
   Username: superadmin
   Password: password123

📖 Reader Account:  
   Username: reader1
   Password: reader123
```

## 🔧 Setup chi tiết (First time)

### 1️⃣ **Cài đặt Dependencies**
```powershell
# Backend dependencies
pip install -r requirements.txt

# Frontend dependencies  
cd library_frontend
npm install
cd ..
```

### 2️⃣ **Setup Database**
```sql
# Tạo database trong MySQL
mysql -u root -p
> CREATE DATABASE library_soa_db;
> exit

# Import sample data
mysql -u root -p library_soa_db < database_setup.sql
```

### 3️⃣ **Environment Configuration**
```powershell
# Copy và chỉnh sửa .env file
cp .env.example .env

# Cấu hình database connection trong .env:
# DB_NAME=library_soa_db
# DB_USER=root  
# DB_PASSWORD=yourpassword
# DB_HOST=localhost
# DB_PORT=3306
```

## 📊 Database Schema

```sql
-- Users (User Service)
users: id, username, email, password, first_name, last_name, role, is_active, created_at, updated_at

-- Books (Book Service)  
books: id, title, author, isbn, category, publisher, publication_year, total_copies, available_copies, description, created_at, updated_at

-- Borrow Records (Borrow Service)
borrow_records: id, user_id, book_id, borrow_date, due_date, return_date, status, notes, created_at, updated_at
```

## 🔐 Role-Based Access Control

```
👑 Admin:
   ✅ User management
   ✅ Book CRUD operations  
   ✅ Borrow records management
   ✅ System statistics

📖 Reader:
   ✅ Browse books
   ✅ Borrow/return books
   ✅ View personal history
   ❌ Admin functions
```

## 🌐 API Testing

### **Via Postman:**
Import `Library_SOA_3Services.postman_collection.json` vào Postman để test APIs

### **Key Endpoints:**
```bash
# Authentication (via Gateway)
POST http://127.0.0.1:8000/api/users/login/

# Books (via Gateway)  
GET http://127.0.0.1:8000/api/books/

# Borrow (via Gateway)
POST http://127.0.0.1:8000/api/borrows/borrow/
```

## 🏗️ SOA Architecture Benefits

✅ **Service Independence** - Lỗi 1 service không làm sập hệ thống  
✅ **Fault Tolerance** - API Gateway có retry mechanism  
✅ **Scalability** - Scale từng service độc lập  
✅ **Maintainability** - Code tách biệt theo business domain  
✅ **Technology Flexibility** - Mỗi service có thể dùng tech stack khác nhau

## 🚨 Troubleshooting

### **Services không start được:**
```powershell
# Kiểm tra port conflicts
netstat -an | findstr "8000 8001 8002 8003"

# Restart services
.\start_services.ps1
```

### **Database connection error:**
- Kiểm tra MySQL service đang chạy
- Verify credentials trong `.env`
- Đảm bảo database `library_soa_db` đã được tạo

### **Frontend không connect được backend:**
- Backend services phải chạy trước
- Check CORS settings
- Verify API Gateway đang chạy trên port 8000

---

## 📝 Documentation

- 📖 **README.md** - Project overview (this file)
- 📖 **STARTUP_GUIDE.md** - Quick start instructions  
- 🔗 **Postman Collection** - API testing guide

---

**🏆 Built with Service-Oriented Architecture principles for scalability and maintainability**

- ✅ **SOA Architecture**: Các service độc lập, giao tiếp qua REST API
- ✅ **JWT Authentication**: Bảo mật với JSON Web Tokens  
- ✅ **Inter-Service Communication**: Services gọi lẫn nhau
- ✅ **Role-based Access**: Phân quyền theo vai trò
- ✅ **Search & Filter**: Tìm kiếm sách đa tiêu chí
- ✅ **Availability Tracking**: Theo dõi số lượng sách

## 🔄 Luồng hoạt động

1. **User đăng ký/đăng nhập** → User Service
2. **Tìm sách** → Book Service  
3. **Mượn sách** → Borrow Service gọi Book Service (cập nhật số lượng)
4. **Trả sách** → Borrow Service gọi Book Service (cập nhật số lượng)

## 🐛 Troubleshooting

### Lỗi database connection
```bash
# Kiểm tra MySQL đã chạy
mysql -u root -p

# Kiểm tra database đã tạo
SHOW DATABASES;
USE library_soa_db;
SHOW TABLES;
```

### Lỗi port đã sử dụng
```bash
# Windows
netstat -ano | findstr :8001

# Linux/Mac  
lsof -i :8001
```

## 📞 Hỗ trợ

- 📧 Email: nguyendung130504@gmail.com
- 📖 Documentation: [Link to docs]
- 🐙 GitHub: [Repository URL]

---

**🎉 Chúc bạn thành công với dự án Library SOA!**