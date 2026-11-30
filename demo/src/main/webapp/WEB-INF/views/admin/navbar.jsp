<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<nav class="navbar navbar-expand-lg navbar-dark mb-4" style="background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); border-radius: 12px;">
    <div class="container-fluid">
        <a class="navbar-brand fw-bold" href="<c:url value='/admin/categories'/>">
            <i class="bi bi-speedometer2 me-2"></i>Admin Panel
        </a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#adminNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="adminNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/admin/categories'/>">Danh mục</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/admin/users'/>">Người dùng</a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="<c:url value='/'/>">Trang chủ</a>
                </li>
            </ul>
            <div class="d-flex align-items-center">
                <span class="text-white-50 small me-3">
                    <i class="bi bi-person-circle me-1"></i>${sessionScope.currentUser.username}
                    <span class="badge bg-warning text-dark ms-1">${sessionScope.currentUser.role}</span>
                </span>
                <form action="<c:url value='/logout'/>" method="post">
                    <button type="submit" class="btn btn-sm btn-outline-light">
                        <i class="bi bi-box-arrow-right me-1"></i>Đăng xuất
                    </button>
                </form>
            </div>
        </div>
    </div>
</nav>
