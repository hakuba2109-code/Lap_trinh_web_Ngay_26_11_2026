<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${isEdit ? 'Sửa' : 'Thêm'} Người dùng - Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">
    <style>
        body { background: #f1f5f9; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }
        .card { border: none; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.08); }
    </style>
</head>
<body>
<div class="container py-4">
    <jsp:include page="../navbar.jsp" />

    <div class="row justify-content-center">
        <div class="col-md-7">
            <div class="card p-4">
                <h4 class="fw-bold mb-3">
                    <i class="bi bi-person-gear me-2"></i>
                    <c:choose>
                        <c:when test="${isEdit}">Sửa người dùng #${user.id}</c:when>
                        <c:otherwise>Thêm người dùng mới</c:otherwise>
                    </c:choose>
                </h4>

                <c:if test="${not empty error}">
                    <div class="alert alert-danger alert-dismissible fade show">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${isEdit}">
                        <form action="<c:url value='/admin/users/update/${user.id}'/>" method="post">
                    </c:when>
                    <c:otherwise>
                        <form action="<c:url value='/admin/users/save'/>" method="post">
                    </c:otherwise>
                </c:choose>

                    <div class="mb-3">
                        <label class="form-label fw-semibold">Username <span class="text-danger">*</span></label>
                        <input type="text" name="username" value="${user.username}" class="form-control" required>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Họ và tên <span class="text-danger">*</span></label>
                            <input type="text" name="fullname" value="${user.fullname}" class="form-control" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Email <span class="text-danger">*</span></label>
                            <input type="email" name="email" value="${user.email}" class="form-control" required>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">Vai trò</label>
                            <select name="role" class="form-select">
                                <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
                                <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
                            </select>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-semibold">
                                Mật khẩu <c:if test="${not isEdit}"><span class="text-danger">*</span></c:if>
                            </label>
                            <input type="password" name="password" class="form-control"
                                   ${not isEdit ? 'required' : ''}
                                   placeholder="${isEdit ? 'Để trống nếu không đổi' : 'Nhập mật khẩu'}">
                        </div>
                    </div>

                    <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-primary flex-grow-1">
                            <i class="bi bi-check-lg me-1"></i>Lưu
                        </button>
                        <a href="<c:url value='/admin/users'/>" class="btn btn-secondary">
                            <i class="bi bi-x-lg me-1"></i>Hủy
                        </a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
