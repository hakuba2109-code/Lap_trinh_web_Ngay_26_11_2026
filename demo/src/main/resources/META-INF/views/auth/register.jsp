<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 2rem 1rem;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .auth-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            width: 100%;
            max-width: 480px;
            padding: 2.5rem;
        }
        .auth-icon {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.6rem;
            margin-bottom: 0.8rem;
        }
        .form-control {
            border-radius: 10px;
            padding: 0.65rem 1rem;
        }
        .btn-primary-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 10px;
            padding: 0.75rem;
            font-weight: 600;
            color: white;
            transition: all 0.2s;
        }
        .btn-primary-gradient:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
            color: white;
        }
    </style>
</head>
<body>

<div class="auth-card">
    <div class="text-center mb-4">
        <div class="auth-icon">
            <i class="bi bi-person-plus-fill"></i>
        </div>
        <h3 class="fw-bold text-dark mb-1">Tạo tài khoản mới</h3>
        <p class="text-muted small">Điền thông tin bên dưới để bắt đầu</p>
    </div>

    <c:if test="${not empty error}">
        <div class="alert alert-danger alert-dismissible fade show rounded-3 small" role="alert">
            <i class="bi bi-exclamation-circle-fill me-2"></i>${error}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <form action="<c:url value='/register'/>" method="post">
        <div class="mb-3">
            <label class="form-label fw-semibold small text-secondary">Họ và tên</label>
            <input type="text" name="fullname" value="${user.fullname}" class="form-control" placeholder="Nguyễn Văn A" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold small text-secondary">Tên đăng nhập</label>
            <input type="text" name="username" value="${user.username}" class="form-control" placeholder="nguyenvana" required>
        </div>

        <div class="mb-3">
            <label class="form-label fw-semibold small text-secondary">Email</label>
            <input type="email" name="email" value="${user.email}" class="form-control" placeholder="example@gmail.com" required>
        </div>

        <div class="row">
            <div class="col-md-6 mb-3">
                <label class="form-label fw-semibold small text-secondary">Mật khẩu</label>
                <input type="password" name="password" class="form-control" placeholder="••••••••" required>
            </div>
            <div class="col-md-6 mb-4">
                <label class="form-label fw-semibold small text-secondary">Xác nhận mật khẩu</label>
                <input type="password" name="confirmPassword" class="form-control" placeholder="••••••••" required>
            </div>
        </div>

        <button type="submit" class="btn btn-primary-gradient w-100 mb-3">
            <i class="bi bi-check2-circle me-2"></i>Đăng ký tài khoản
        </button>

        <div class="text-center small text-muted">
            Đã có tài khoản? 
            <a href="<c:url value='/login'/>" class="text-decoration-none fw-bold" style="color: #667eea;">Đăng nhập</a>
        </div>
    </form>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>