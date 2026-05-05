<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@page import="java.net.URLEncoder"%>
<%@page import="model.Customer"%>
<%
    // Lấy thông tin tài khoản đang đăng nhập
    Customer acc = (Customer) session.getAttribute("account");
    String username = (acc != null) ? acc.getUsername() : "";
    
    // Xóa trạng thái cũ khi vừa mở trang QR lên
    application.removeAttribute("PAY_" + username);

    String myIpAndPort = "10.31.69.161:9999"; 
    
    // Tạo link dẫn vào file quét trên điện thoại và Mã hóa nó (Encode)
    String rawUrl = "http://" + myIpAndPort + "/Assignment_1/phone_scan.jsp?u=" + username;
    String encodedUrl = URLEncoder.encode(rawUrl, "UTF-8");
%>
<!DOCTYPE html>
<html>
<head>
    <title>Thanh toán hóa đơn</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; text-align: center; padding-top: 50px; }
        .qr-box { background: white; width: 400px; margin: 0 auto; padding: 30px; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.1); }
        .total-price { font-size: 24px; color: #cc0000; font-weight: bold; margin: 15px 0; }
        .qr-image { width: 100%; border: 2px dashed #ccc; padding: 10px; border-radius: 10px; box-sizing: border-box; }
    </style>
</head>
<body>

    <div class="qr-box">
        <h2 style="color: #28a745;">✅ ĐANG CHỜ THANH TOÁN...</h2>
        <p>Vui lòng dùng Zalo hoặc Camera điện thoại quét mã này!</p>
        
        <div class="total-price">
            Số tiền: <fmt:formatNumber value="${totalAmount}" pattern="#,###"/> VNĐ
        </div>

        <img class="qr-image" src="https://api.qrserver.com/v1/create-qr-code/?size=300x300&data=<%= encodedUrl %>" alt="Mã QR Thanh Toán">

        <p style="color: #007bff; font-weight: bold; margin-top: 20px;" id="status-text">
            ⏳ Hệ thống đang lắng nghe...
        </p>
        
        <a href="product?action=home" style="display: inline-block; margin-top: 15px; padding: 10px 20px; background: #dc3545; color: white; text-decoration: none; border-radius: 5px;">❌ Hủy giao dịch</a>
    </div>

    <script>
        const user = '<%= username %>';
        
        setInterval(function() {
            fetch('check_status.jsp?u=' + user)
                .then(response => response.text())
                .then(text => {
                    if (text.trim() === 'DONE') {
                        document.getElementById('status-text').innerHTML = "🎉 Đã nhận được tiền! Đang xử lý...";
                        document.getElementById('status-text').style.color = "green";
                        
                        // Chuyển hướng về Servlet để lưu Database
                        window.location.href = "cart?action=confirmPayment"; 
                    }
                });
        }, 2000); 
    </script>
</body>
</html>