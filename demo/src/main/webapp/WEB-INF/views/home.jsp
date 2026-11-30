<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trang Chủ - Hệ Thống Quản Lý</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .welcome-card {
            background: #ffffff;
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            overflow: hidden;
            width: 100%;
            max-width: 480px;
            padding: 2.5rem;
            text-align: center;
        }
        .welcome-icon {
            width: 64px;
            height: 64px;
            background: linear-gradient(135deg, #667eea, #764ba2);
            color: white;
            border-radius: 50%;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            margin-bottom: 1rem;
            box-shadow: 0 8px 16px rgba(102, 126, 234, 0.3);
        }
        .logout-btn {
            background: #dc3545;
            color: white;
            border: none;
            border-radius: 10px;
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
            cursor: pointer;
            transition: opacity 0.2s;
        }
        .logout-btn:hover {
            opacity: 0.9;
        }
    </style>
</head>
<body>

<div class="welcome-card">
    <div class="welcome-icon">
        <i class="bi bi-house-door-fill"></i>
    </div>
    <h3 class="fw-bold text-dark mb-3">Chào mừng bạn đến với hệ thống!</h3>
    
    <c:choose>
        <c:when test="${not empty currentUser}">
            <p class="text-muted small mb-3">Người dùng: <strong>${currentUser.username}</strong>
                <span class="badge bg-secondary">${currentUser.role}</span></p>
            <c:if test="${currentUser.role == 'ADMIN'}">
                <div class="d-flex flex-column gap-2 mb-3">
                    <a href="<c:url value='/admin/categories'/>" class="btn btn-primary-gradient text-decoration-none">
                        <i class="bi bi-tags me-2"></i>Quản lý Danh mục
                    </a>
                    <a href="<c:url value='/admin/users'/>" class="btn btn-outline-primary rounded-3 text-decoration-none">
                        <i class="bi bi-people me-2"></i>Quản lý Người dùng
                    </a>
                </div>
            </c:if>
            <form action="<c:url value='/logout'/>" method="post" style="display:inline">
                <button type="submit" class="logout-btn">Đăng xuất</button>
            </form>
        </c:when>
        <c:otherwise>
            <p class="text-muted small">Chưa đăng nhập. <a href="<c:url value='/login'/>">Đăng nhập</a> hoặc <a href="<c:url value='/register'/>">Đăng ký</a></p>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>