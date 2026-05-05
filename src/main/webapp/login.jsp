<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng nhập hệ thống</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 350px; text-align: center; }
        .login-box input { width: 90%; padding: 10px; margin: 10px 0; border: 1px solid #ccc; border-radius: 4px; font-size: 14px;}
        .login-box button { width: 95%; padding: 10px; background: #cc0000; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; font-size: 16px; margin-top: 10px;}
        .login-box button:hover { background: #aa0000; }
        .error { color: red; font-size: 14px; margin-bottom: 10px; font-weight: bold;}
    </style>
</head>
<body>
    <div class="login-box">
        <h2 style="color: #333;">ĐĂNG NHẬP</h2>
        
        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <form action="login" method="POST">
            <input type="text" name="txtUser" placeholder="Tên đăng nhập (VD: admin)" required>
            <input type="password" name="txtPass" placeholder="Mật khẩu (VD: 123)" required>
            <button type="submit">ĐĂNG NHẬP</button>
            <p>Chưa có tài khoản? <a href="register.jsp">Đăng ký ngay</a></p>
        </form>
        
        <p style="margin-top: 20px;">
            <a href="product?action=home" style="color: #666; text-decoration: none;">🏠 Quay lại trang chủ</a>
        </p>
    </div>
</body>
</html>