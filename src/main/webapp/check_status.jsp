<%@page contentType="text/plain;charset=UTF-8"%>
<%
    // Đọc trạng thái thanh toán từ bộ nhớ chung của Server
    String u = request.getParameter("u");
    String status = (String) application.getAttribute("PAY_" + u);
    out.print(status != null ? status : "WAITING");
%>