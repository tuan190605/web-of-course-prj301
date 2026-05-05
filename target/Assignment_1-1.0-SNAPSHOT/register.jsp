<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
    <title>Đăng ký tài khoản</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .login-box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.1); width: 400px; text-align: center; }
        .login-box input { width: 90%; padding: 10px; margin: 8px 0; border: 1px solid #ccc; border-radius: 4px; font-size: 14px;}
        .login-box button { width: 95%; padding: 10px; background: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer; font-weight: bold; font-size: 16px; margin-top: 15px;}
        .login-box button:hover { background: #218838; }
        .error { color: red; font-size: 14px; margin-bottom: 10px; font-weight: bold;}
    </style>
</head>
<body>
    <div class="login-box">
        <h2 style="color: #333;">ĐĂNG KÝ TÀI KHOẢN</h2>
        
        <c:if test="${not empty error}">
            <div class="error">❌ ${error}</div>
        </c:if>

        <form action="register" method="POST">
            <input type="text" name="txtName" placeholder="Họ và Tên (*)" required>
            <input type="email" name="txtEmail" placeholder="Email (*)" required>
            <input type="text" name="txtPhone" placeholder="Số điện thoại (*)" required>
            <input type="text" name="txtAddress" placeholder="Địa chỉ (*)" required>
            <hr style="border: 0.5px solid #eee; margin: 15px 0;">
            <input type="text" name="txtUser" placeholder="Tên đăng nhập viết liền (*)" required>
            <input type="password" name="txtPass" placeholder="Mật khẩu (*)" required>
            
            <button type="submit">ĐĂNG KÝ NGAY</button>
        </form>
        
        <p style="margin-top: 20px; font-size: 14px;">
            Đã có tài khoản? <a href="login.jsp" style="color: #007bff; text-decoration: none; font-weight: bold;">Đăng nhập</a>
        </p>
    </div>
</body>
</html>