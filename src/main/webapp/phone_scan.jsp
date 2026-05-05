<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    String user = request.getParameter("u");
    // Nếu điện thoại bấm nút Xác nhận, ta lưu trạng thái "DONE" vào bộ nhớ Server
    if (request.getParameter("confirm") != null) {
        application.setAttribute("PAY_" + user, "DONE");
%>
        <h2 style="color: green; text-align: center; margin-top: 50px;">✅ CHUYỂN TIỀN THÀNH CÔNG!</h2>
        <p style="text-align: center;">Bạn có thể nhìn lên màn hình máy tính bây giờ!</p>
<%
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Xác nhận thanh toán</title>
</head>
<body style="font-family: Arial; text-align: center; padding: 20px; background: #f4f4f4;">
    <div style="background: white; padding: 30px; border-radius: 10px; box-shadow: 0 0 10px rgba(0,0,0,0.1);">
        <h2 style="color: #007bff;">🏦 NGÂN HÀNG DEMO</h2>
        <p>Xác nhận chuyển tiền cho hóa đơn của tài khoản: <b><%= user %></b></p>
        <p style="font-size: 20px; color: red; font-weight: bold;">Số tiền: ${totalAmount} VNĐ</p>
        
        <form method="POST">
            <input type="hidden" name="u" value="<%= user %>">
            <button type="submit" name="confirm" value="1" style="background: #28a745; color: white; border: none; padding: 15px; width: 100%; border-radius: 5px; font-size: 18px; font-weight: bold; margin-top: 20px;">
                💸 XÁC NHẬN CHUYỂN TIỀN
            </button>
        </form>
    </div>
</body>
</html>