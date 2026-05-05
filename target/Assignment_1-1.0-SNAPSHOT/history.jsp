<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<!DOCTYPE html>
<html>
<head>
    <title>Quản lý đơn hàng</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f9f9f9; margin: 0; padding: 20px; }
        .container { max-width: 1000px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 0 10px rgba(0,0,0,0.05); }
        h2 { color: #333; text-align: center; margin-bottom: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 12px; text-align: center; }
        th { background-color: #f4f4f4; color: #333; }
        tr:hover { background-color: #f1f1f1; }
        
        /* Chỉnh màu cho Trạng thái */
        .badge { padding: 6px 12px; border-radius: 20px; font-size: 13px; font-weight: bold; }
        .pending { background-color: #ffc107; color: #000; } /* Màu vàng */
        .delivered { background-color: #28a745; color: #fff; } /* Màu xanh lá */
        
        /* Nút bấm của Admin */
        .btn-action { padding: 6px 12px; border-radius: 4px; text-decoration: none; font-size: 13px; font-weight: bold; color: white; display: inline-block; margin: 2px; }
        .btn-deliver { background-color: #007bff; }
        .btn-deliver:hover { background-color: #0056b3; }
        .btn-undo { background-color: #dc3545; }
        .btn-undo:hover { background-color: #c82333; }
    </style>
</head>
<body>
    <div class="container">
        <c:choose>
            <c:when test="${sessionScope.account.role == 1}">
                <h2>📦 QUẢN LÝ TẤT CẢ ĐƠN HÀNG (DÀNH CHO ADMIN)</h2>
            </c:when>
            <c:otherwise>
                <h2>🛍️ LỊCH SỬ MUA HÀNG CỦA BẠN</h2>
            </c:otherwise>
        </c:choose>

        <a href="product?action=home" style="text-decoration: none; color: #555; font-weight: bold;">🏠 Quay lại Trang chủ</a>

        <table>
            <thead>
                <tr>
                    <th>Mã Đơn</th>
                    <th>Ngày Đặt</th>
                    <c:if test="${sessionScope.account.role == 1}">
                        <th>Tên Khách Hàng</th>
                    </c:if>
                    <th>Tổng Tiền</th>
                    <th>Trạng Thái</th>
                    <c:if test="${sessionScope.account.role == 1}">
                        <th>Hành Động</th>
                    </c:if>
                </tr>
            </thead>
            <tbody>
                <c:if test="${empty listOrders}">
                    <tr><td colspan="6" style="text-align: center; padding: 20px; color: #777;">Chưa có đơn hàng nào!</td></tr>
                </c:if>

                <c:forEach items="${listOrders}" var="o">
                    <tr>
                        <td style="font-weight: bold;">#${o.orderID}</td>
                        <td>${o.orderDate}</td>
                        <c:if test="${sessionScope.account.role == 1}">
                            <td>${o.customerName}</td>
                        </c:if>
                        <td style="color: #cc0000; font-weight: bold;"><fmt:formatNumber value="${o.totalAmount}" pattern="#,###"/> đ</td>
                        <td>
                            <c:choose>
                                <c:when test="${o.status == 0}">
                                    <span class="badge pending">⏳ Chưa giao</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge delivered">✅ Đã giao</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        
                        <c:if test="${sessionScope.account.role == 1}">
                            <td>
                                <c:choose>
                                    <c:when test="${o.status == 0}">
                                        <a href="order?action=updateStatus&id=${o.orderID}&status=1" class="btn-action btn-deliver" onclick="return confirm('Xác nhận đã giao đơn hàng #${o.orderID}?');">✔️ Chốt Giao</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="order?action=updateStatus&id=${o.orderID}&status=0" class="btn-action btn-undo" onclick="return confirm('Hoàn tác trạng thái về Chưa giao?');">🔄 Hoàn tác</a>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </c:if>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>