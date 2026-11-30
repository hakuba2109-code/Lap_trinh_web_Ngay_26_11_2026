# BaiTap_26_11_2026 — Spring Boot 4 + JSP/JSTL

Đồ án quản lý người dùng & danh mục với phân quyền ADMIN, xây dựng bằng **Spring Boot 4.1.1**, **JSP/JSTL**, **Spring Data JPA** và **PostgreSQL**.

## Công nghệ sử dụng

- Java 25, Spring Boot 4.1.1
- Spring MVC + JSP (Jasper) + JSTL (Jakarta)
- Spring Data JPA / Hibernate ORM
- PostgreSQL 15
- Lombok, Maven Wrapper
- Bootstrap 5 + Bootstrap Icons (CDN)

## Cấu trúc thư mục

```
demo/
├── pom.xml
└── src/main/
    ├── java/vn/iotstar/
    │   ├── DemoApplication.java
    │   ├── controllers/
    │   │   ├── AuthController.java          # Đăng ký / Đăng nhập / Đăng xuất
    │   │   ├── HomeController.java          # Trang chủ
    │   │   └── admin/
    │   │       ├── AdminCategoryController.java  # CRUD Category
    │   │       └── AdminUserController.java      # CRUD User
    │   ├── entity/
    │   │   ├── User.java                    # Bảng users
    │   │   └── Category.java                # Bảng categories
    │   ├── repository/
    │   │   ├── UserRepository.java
    │   │   └── CategoryRepository.java
    │   └── service/
    │       ├── UserService.java / impl/UserServiceImpl.java
    │       └── CategoryService.java / impl/CategoryServiceImpl.java
    ├── resources/application.properties
    └── webapp/WEB-INF/views/
        ├── auth/       (login.jsp, register.jsp)
        ├── home.jsp
        └── admin/      (navbar.jsp, category/, user/)
```

## Cấu hình database

File `src/main/resources/application.properties`:

```properties
server.port=8090
spring.mvc.view.prefix=/WEB-INF/views/
spring.mvc.view.suffix=.jsp

spring.datasource.url=jdbc:postgresql://localhost:5432/baitap_web_26_11_2026
spring.datasource.username=postgres
spring.datasource.password=...
spring.jpa.hibernate.ddl-auto=update
```

DDL đầy đủ của 2 bảng `users` và `categories` nằm trong `CSDL/sql.sql` (kèm tài khoản admin mẫu).

## Tài khoản mẫu

| Username | Password  | Role  |
|----------|-----------|-------|
| admin    | admin123  | ADMIN |

> Tạo bằng script `CSDL/sql.sql` hoặc đăng ký tài khoản rồi cập nhật cột `role = 'ADMIN'` trong DB.

## Chức năng

### Xác thực (tất cả user)

| Method | URL           | Mô tả                          |
|--------|---------------|--------------------------------|
| GET    | `/login`      | Form đăng nhập                 |
| POST   | `/login`      | Xử lý đăng nhập (lưu session)  |
| GET    | `/register`   | Form đăng ký                   |
| POST   | `/register`   | Đăng ký tài khoản mới          |
| POST   | `/logout`     | Đăng xuất                      |

Sau khi đăng nhập: **ADMIN** → `/admin/categories`, **USER** → `/`.

### Admin — Category (`/admin/categories`)

| Method | URL                        | Mô tả                                   |
|--------|----------------------------|-----------------------------------------|
| GET    | `/admin/categories`        | Danh sách + tìm kiếm + phân trang       |
| GET    | `/admin/categories/add`    | Form thêm mới                           |
| POST   | `/admin/categories/save`   | Lưu (thêm mới hoặc cập nhật qua `id`)   |
| GET    | `/admin/categories/edit/{id}` | Form chỉnh sửa                        |
| POST   | `/admin/categories/delete/{id}` | Xóa (có confirm)                  |

Tham số query: `keyword` (tìm theo tên, không phân biệt hoa thường), `page` (mặc định 1), `size` (mặc định 5).

### Admin — User (`/admin/users`)

| Method | URL                      | Mô tả                                          |
|--------|--------------------------|------------------------------------------------|
| GET    | `/admin/users`           | Danh sách + tìm kiếm + phân trang              |
| GET    | `/admin/users/add`       | Form thêm mới                                  |
| POST   | `/admin/users/save`      | Thêm mới (kiểm tra trùng username/email)       |
| GET    | `/admin/users/edit/{id}` | Form chỉnh sửa                                 |
| POST   | `/admin/users/update/{id}` | Cập nhật (password để trống = giữ nguyên)    |
| POST   | `/admin/users/delete/{id}` | Xóa (không cho xóa chính mình)              |

Tìm kiếm `keyword` theo `username`, `fullname` hoặc `email`.

## Phân quyền

- Mỗi method trong `AdminCategoryController` / `AdminUserController` kiểm tra `session.currentUser` có `role = "ADMIN"`, nếu không sẽ redirect về `/login`.
- Trang chủ (`home.jsp`) hiển thị menu quản trị chỉ khi `currentUser.role == 'ADMIN'`.
- Nút xóa tài khoản của chính mình bị ẩn trên UI và chặn ở server.

## Chạy dự án

```bash
cd demo
./mvnw spring-boot:run        # Linux/macOS
mvnw.cmd spring-boot:run      # Windows
```

Truy cập: `http://localhost:8090`
