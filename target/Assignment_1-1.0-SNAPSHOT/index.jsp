<%-- 
    Document   : index
    Created on : Mar 9, 2026, 8:47:19 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <title>Trang chủ - Phi Long Fake</title>
        <style>
            .toast-success {
                position: fixed; 
                top: 20px; 
                right: 20px; 
                background-color: #4CAF50; 
                color: white;
                padding: 16px 24px;
                border-radius: 8px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.2);
                display: flex;
                align-items: center;
                gap: 12px;
                z-index: 9999; 
                font-size: 16px;
                font-weight: bold;

                transform: translateX(120%);
                animation: slideIn 0.5s forwards ease-out;

                transition: opacity 0.5s ease, transform 0.5s ease;
            }

            @keyframes slideIn {
                to { transform: translateX(0); }
            }

            .toast-close {
                margin-left: 15px;
                cursor: pointer;
                font-size: 20px;
                opacity: 0.7;
                transition: opacity 0.3s;
            }
            .toast-close:hover { opacity: 1; }

            .toast-hide {
                opacity: 0;
                transform: translateY(-20px);
            }
            body { font-family: Arial, sans-serif; margin: 0; padding: 0; background-color: #f4f4f4; }


            .container { display: flex; max-width: 1200px; margin: 20px auto; }
            /* --- BẮT ĐẦU CSS SIDEBAR (ĐÃ PHÓNG TO BẰNG MENU THẢ XUỐNG) --- */
            .sidebar { 
                width: 280px; /* TĂNG ĐỘ RỘNG LÊN 280PX CHO BẰNG ĐÚNG MENU KIA */
                background: white; 
                border-radius: 10px; 
                box-shadow: 0 4px 15px rgba(0,0,0,0.1); 
                padding: 10px 0; 
                display: flex;
                flex-direction: column;
                flex-shrink: 0; 
                height: fit-content; 
                z-index: 10;
            }
            
            .sidebar h3 { display: none; } 

            .sidebar a {
                padding: 12px 20px; /* Tăng độ rộng các dòng cho thoáng đãng */
                color: #333;
                text-decoration: none;
                font-size: 14px; /* Phóng to chữ lên một xíu */
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 15px;
                transition: all 0.2s;
            }

            .sidebar a i { font-size: 20px; color: #555; width: 24px; text-align: center; }

            .sidebar a:hover { color: #d70018; background-color: #f3f4f6; }
            .sidebar a:hover i { color: #d70018; }
            /* --- KẾT THÚC CSS SIDEBAR --- */

        
        .footer {
            background-color: #222; 
            color: #ddd; 
            padding: 40px 0 0 0;
            margin-top: 50px; 
            font-size: 14px;
            font-family: Arial, sans-serif;
        }
        .footer-container {
            max-width: 1200px;
            margin: 0 auto;
            display: flex;
            flex-wrap: wrap;
            justify-content: space-between;
            padding: 0 20px 30px 20px;
            gap: 20px;
        }
        .footer-col {
            flex: 1;
            min-width: 250px;
        }
        .footer-col h3 {
            color: #fff;
            font-size: 16px;
            border-bottom: 2px solid #cc0000; 
            padding-bottom: 10px;
            margin-bottom: 15px;
            display: inline-block;
            text-transform: uppercase;
        }
        .footer-col p {
            line-height: 1.6;
            margin: 8px 0;
        }
        .footer-col ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }
        .footer-col ul li {
            margin-bottom: 10px;
        }
        .footer-col ul li a {
            color: #ddd;
            text-decoration: none;
            transition: color 0.3s, padding-left 0.3s;
        }
        .footer-col ul li a:hover {
            color: #cc0000; 
            padding-left: 5px; 
        }
        .footer-bottom {
            background-color: #111; 
            color: #888;
            text-align: center;
            padding: 15px 0;
            font-size: 13px;
        }
        /* --- BẮT ĐẦU CSS ĐÃ TINH CHỈNH THEO CellphoneS --- */
            .main-content { 
                flex: 1; 
                margin-left: 20px; 
                display: grid; 
                grid-template-columns: repeat(4, 1fr); 
                gap: 15px; 
            }
            
            .product-card { 
                background: white; 
                padding: 15px; 
                border-radius: 10px; 
                transition: all 0.3s ease; 
                border: 1px solid #e0e0e0; 
                position: relative; 
                display: flex;
                flex-direction: column;
                box-shadow: 0 1px 2px 0 rgba(60,64,67,.1), 0 2px 6px 2px rgba(60,64,67,.15);
            }
            
            .product-card:hover { 
                box-shadow: 0 4px 15px rgba(0,0,0,0.15); 
                transform: translateY(-5px); 
                z-index: 1;
            }
            
            .product-card a.product-link { 
                text-decoration: none; 
                color: inherit; 
                display: flex; 
                flex-direction: column;
                height: 100%;
            }
            
            .product-card img { 
                width: 100%; 
                height: 160px; 
                object-fit: contain; 
                transition: transform 0.3s ease; 
                margin-bottom: 10px;
            }
            
            .product-card:hover img {
                transform: scale(1.05)
            }

            .product-card h4 { 
                font-size: 14px; 
                color: #333; 
                margin: 0 0 10px 0;
                line-height: 1.4;
                height: 40px; 
                overflow: hidden; 
                display: -webkit-box;
                -webkit-line-clamp: 2; 
                -webkit-box-orient: vertical;
                transition: color 0.3s;
                text-align: left;
            }
            
            .product-card:hover h4 { color: #d70018; }

            /* --- ĐIỀU CHỈNH NHÃN GIẢM GIÁ (image_4.png / image_5.png) --- */
            .sale-badge {
                position: absolute;
                top: 0;
                left: 0;
                background: #d70018; /* Màu đỏ */
                color: white;
                padding: 4px 10px;
                border-radius: 5px; /* Bo góc đơn giản, đều */
                font-weight: bold;
                font-size: 12px;
                z-index: 2;
                box-shadow: 2px 2px 5px rgba(0,0,0,0.1); /* Soft box-shadow */
            }

            /* --- TẠO NHÃN TRẢ GÓP MỚI (image_5.png) --- */
            .installment-badge {
                position: absolute;
                top: 0;
                right: 0;
                background: #e9f0f9; /* Màu xanh dương nhạt */
                color: #004c8f; /* Màu chữ xanh đậm */
                padding: 4px 10px;
                border-radius: 5px; /* Bo góc đơn giản, đều */
                font-weight: bold;
                font-size: 12px;
                z-index: 2;
                box-shadow: 2px 2px 5px rgba(0,0,0,0.1);
            }

            .price-container {
                margin-top: auto; 
                text-align: left;
                display: flex;
                flex-wrap: wrap;
                align-items: flex-end;
                gap: 8px;
            }

            .new-price { color: #d70018; font-weight: bold; font-size: 16px; }
            .old-price { color: #707070; text-decoration: line-through; font-size: 13px; font-weight: 500; }
            /* --- KẾT THÚC CSS ĐÃ TINH CHỈNH --- */

            /* --- BẮT ĐẦU CSS HEADER CELLPHONES --- */

            /* --- THÊM CLASS NÀY ĐỂ BỌC TOÀN BỘ HEADER --- */
/* --- BẮT ĐẦU CSS HEADER CELLPHONES (ĐÃ SỬA LỖI CO RÚM) --- */
            .cps-header-wrapper {
                /* ĐÂY LÀ DÒNG MA THUẬT: Gradient từ Hồng (#ff4b8b) sang Đỏ (#d70018) */
                background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%);
                
                position: sticky;
                top: 0;
                z-index: 1000;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }

            .cps-topbar {
                background-color: transparent; 
                color: white;
                font-size: 12px;
                display: flex;
                justify-content: center;
                gap: 25px;
                padding: 6px 0;
            }
            .cps-topbar span { color: white; text-decoration: none; display: flex; align-items: center; gap: 5px; }
            .cps-overlay {
                position: fixed;
                top: 0; left: 0; width: 100vw; height: 100vh;
                background: rgba(0,0,0,0.6); /* Nền đen mờ 60% */
                z-index: 999; /* Nằm ngay dưới Header (1000) */
                display: none; /* Ẩn đi chờ khi nào bấm mới hiện */
            }

            /* --- MENU DANH MỤC THẢ XUỐNG --- */
            /* --- SỬA LẠI HEADER CONTAINER ĐỂ LÀM CỘT MỐC --- */
            .cps-header-container {
                width: 1200px; 
                display: flex;
                align-items: center;
                justify-content: space-between; 
                gap: 15px;
                position: relative; /* BẮT BUỘC CÓ DÒNG NÀY ĐỂ CANH LỀ MENU */
            }

            /* --- MENU DANH MỤC ĐƯỢC ÉP SÁT LỀ TRÁI --- */
/* --- MENU DANH MỤC THẢ XUỐNG (ĐÃ PHÓNG TO & CANH CHỈNH LẠI) --- */
            .cps-category-menu {
                position: absolute;
                left: 0; 
                width: 280px; 
                background: white;
                border-radius: 10px;
                box-shadow: 0 4px 15px rgba(0,0,0,0.2);
                display: none; 
                flex-direction: column;
                padding: 10px 0;
                z-index: 1001; 
                text-align: left;
                margin-top: 440px; /* Xóa cái margin cũ đi */
            }

            .cps-category-menu a {
                padding: 12px 20px; /* TĂNG PADDING CHO CÁC DÒNG CÁCH XA NHAU RA */
                color: #333;
                text-decoration: none;
                font-size: 14px; /* PHÓNG TO CHỮ LÊN 1 XÍU */
                font-weight: 600;
                display: flex;
                align-items: center;
                gap: 15px;
                transition: all 0.2s;
            }

            .cps-category-menu a i { font-size: 20px; color: #555; width: 24px; text-align: center; }

            .cps-category-menu a:hover { color: #d70018; background-color: #f3f4f6; }
            .cps-category-menu a:hover i { color: #d70018; }
            
            .cps-header {
                background-color: transparent; 
                padding: 10px 0 15px 0; 
                display: flex;
                justify-content: center;
            }
            
            /* SỬA LẠI CLASS NÀY ĐỂ KÉO CĂNG VÀ DÀN ĐỀU CÁC THÀNH PHẦN */
            .cps-header-container {
                width: 1200px; /* Cố định chiều rộng tối đa */
                display: flex;
                align-items: center;
                justify-content: space-between; /* Dàn đều các phần tử ra hai mép */
                gap: 15px;
            }
            
            .cps-logo {
                flex-shrink: 0; /* Không cho logo bị thu nhỏ */
            }
            .cps-logo img { height: 40px; transition: transform 0.3s; }
            .cps-logo:hover img { transform: scale(1.05); }

            .cps-btn {
                background-color: rgba(255, 255, 255, 0.2); 
                color: white;
                border-radius: 10px;
                padding: 8px 12px;
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 13px;
                cursor: pointer;
                text-decoration: none;
                border: none;
                white-space: nowrap;
                transition: background 0.3s;
                flex-shrink: 0; /* Không cho các nút bị thu nhỏ */
            }
            .cps-btn:hover { background-color: rgba(255, 255, 255, 0.3); }
            .cps-btn i { font-size: 16px; }

            .cps-search {
                flex: 1; /* Để thanh tìm kiếm tự động dãn ra chiếm hết khoảng trống ở giữa */
                display: flex;
                background: white;
                border-radius: 10px;
                padding: 5px 15px;
                align-items: center;
                max-width: 500px; /* Giới hạn độ dài tối đa của thanh tìm kiếm */
            }
            .cps-search button {
                background: none; border: none; cursor: pointer; color: #555; font-size: 18px; padding-right: 10px;
            }
            .cps-search input {
                border: none;
                outline: none;
                width: 100%;
                padding: 8px 0;
                font-size: 14px;
            }

            .cps-cart {
                display: flex;
                align-items: center;
                color: white;
                text-decoration: none;
                gap: 8px;
                font-size: 13px;
                position: relative;
                flex-shrink: 0;
            }
            .cps-cart i { font-size: 26px; }
            .cps-cart-badge {
                background: #ffb416; 
                color: #333;
                border-radius: 50%;
                width: 18px; height: 18px;
                display: flex; justify-content: center; align-items: center;
                font-size: 11px;
                font-weight: bold;
                position: absolute;
                top: -5px;
                right: -8px;
            }
            
            .cps-account-group { 
                display: flex; 
                gap: 10px; 
                align-items: center; 
                flex-shrink: 0;
            }
            /* --- KẾT THÚC CSS HEADER CELLPHONES --- */
            body { 
                /* Sử dụng đúng dải màu Gradient từ Hồng sang Đỏ của Navbar */
                background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%);
                
                /* Giữ cho nền cố định, khi bạn cuộn chuột sản phẩm sẽ trượt trên nền này */
                background-attachment: fixed; 
                
                /* Đảm bảo nền phủ kín toàn bộ chiều cao trình duyệt */
                background-size: cover;

                font-family: Arial, sans-serif; 
                margin: 0; 
                padding: 0; 
            }
            /* --- BẮT ĐẦU CSS FOOTER CHUẨN HIỆN ĐẠI --- */
            .footer {
                background-color: white; /* Nền trắng cho sạch sẽ trên nền web màu đỏ */
                color: #444;
                padding: 40px 0 0 0;
                margin-top: 50px;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                border-top: 5px solid #d70018; /* Viền đỏ phía trên tạo điểm nhấn */
            }

            .footer-container {
                max-width: 1200px;
                margin: 0 auto;
                display: grid;
                grid-template-columns: repeat(4, 1fr); /* Chia 4 cột đều nhau */
                gap: 30px;
                padding: 0 20px 40px 20px;
            }

            .footer-col h3 {
                color: #d70018;
                font-size: 16px;
                font-weight: bold;
                margin-bottom: 20px;
                text-transform: uppercase;
                position: relative;
            }

            .footer-col p, .footer-col li {
                font-size: 13px;
                line-height: 1.8;
                margin-bottom: 8px;
            }

            .footer-col ul {
                list-style: none;
                padding: 0;
                margin: 0;
            }

            .footer-col ul li a {
                color: #555;
                text-decoration: none;
                transition: 0.3s;
            }

            .footer-col ul li a:hover {
                color: #d70018;
                padding-left: 5px;
            }

            .footer-bottom {
                background-color: #f8f9fa;
                color: #888;
                text-align: center;
                padding: 20px 0;
                font-size: 12px;
                border-top: 1px solid #eee;
            }

            /* Social Icons */
            .social-links {
                display: flex;
                gap: 15px;
                margin-top: 15px;
            }
            .social-links a {
                width: 35px; height: 35px;
                background: #eee;
                display: flex; justify-content: center; align-items: center;
                border-radius: 50%;
                color: #d70018;
                transition: 0.3s;
            }
            .social-links a:hover { background: #d70018; color: white; }
            /* --- KẾT THÚC CSS FOOTER --- */
        </style>
    </head>
    <body>
<div id="cps-overlay" class="cps-overlay"></div>

        <div class="cps-header-wrapper">
            
            <div class="cps-topbar">
                <span><i class="fa-solid fa-medal"></i> Sản phẩm Chính hãng - Xuất VAT đầy đủ</span>
                <span><i class="fa-solid fa-truck-fast"></i> Giao nhanh - Miễn phí cho đơn 300k</span>
                <span><i class="fa-solid fa-arrows-rotate"></i> Thu cũ giá ngon - Lên đời tiết kiệm</span>
                <span><i class="fa-solid fa-money-check-dollar"></i> Trả góp - Lãi suất 0%</span>
                <span><i class="fa-solid fa-phone-volume"></i> 1800 2097</span>
            </div>

            <div class="cps-header">
                <div class="cps-header-container">
                    
                    <a href="product?action=home" class="cps-logo">
                        <img src="https://philong.com.vn/template/2018/images/philong.png" alt="Phi Long Store">
                    </a>

                    <div class="cps-btn" id="btn-danhmuc" style="position: relative;">
                        <i class="fa-solid fa-table-cells-large"></i> Danh mục
                        
                    </div>

                    <form action="product" method="GET" class="cps-search">
                        <input type="hidden" name="action" value="search">
                        <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
                        <input type="text" name="txtSearch" placeholder="Bạn muốn tìm sản phẩm gì hôm nay?..." required>
                    </form>

                    <a href="cart?action=view" class="cps-cart">
                        Giỏ hàng 
                        <div style="position: relative;">
                            <i class="fa-solid fa-cart-shopping"></i>
                            <c:if test="${not empty sessionScope.cart.lineItemList}">
                                <span class="cps-cart-badge">${sessionScope.cart.lineItemList.size()}</span>
                            </c:if>
                        </div>
                    </a>

                    <div class="cps-account-group">
                        <c:choose>
                            <c:when test="${not empty sessionScope.account}">
                                <div style="display: flex; flex-direction: column; gap: 4px;">
                                    <a href="order?action=history" class="cps-btn" style="padding: 4px 10px; font-size: 12px; justify-content: center;">
                                        <i class="fa-solid fa-circle-user"></i> Chào, ${sessionScope.account.customerName}
                                    </a>
                                    <div style="display: flex; gap: 4px;">
                                        <c:if test="${sessionScope.account.role == 1}">
                                            <a href="product?action=setup" class="cps-btn" style="padding: 2px 6px; font-size: 10px; background: #28a745;">+ Thêm SP</a>
                                        </c:if>
                                        <a href="logout" class="cps-btn" style="padding: 2px 6px; font-size: 10px; background: rgba(0,0,0,0.3); flex: 1; justify-content: center;">Đăng xuất</a>
                                    </div>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <a href="login.jsp" class="cps-btn">
                                    Đăng nhập <i class="fa-regular fa-circle-user" style="font-size: 22px;"></i>
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                        <div class="cps-category-menu" id="menu-danhmuc">
                        <c:forEach items="${listCategories}" var="c">
                            <a href="product?action=category&id=${c.categoryID}">
                                <c:choose>
                                    <c:when test="${c.categoryName == 'Máy Tính Xách Tay'}">
                                        <i class="fa-solid fa-laptop" style="width: 20px; text-align: center;"></i>
                                    </c:when>
                                    <c:when test="${c.categoryName == 'Điện Thoại'}">
                                        <i class="fa-solid fa-mobile-screen" style="width: 20px; text-align: center;"></i>
                                    </c:when>
                                    <c:when test="${c.categoryName == 'Máy Tính Bảng'}">
                                        <i class="fa-solid fa-tablet-screen-button" style="width: 20px; text-align: center;"></i>
                                    </c:when>
                                    <c:when test="${c.categoryName == 'Linh Kiện Máy Tính'}">
                                        <i class="fa-solid fa-microchip" style="width: 20px; text-align: center;"></i>
                                    </c:when>
                                    <c:when test="${c.categoryName == 'Phụ Kiện'}">
                                        <i class="fa-solid fa-headphones" style="width: 20px; text-align: center;"></i>
                                    </c:when>
                                    <c:otherwise>
                                        <i class="fa-solid fa-box-open" style="width: 20px; text-align: center;"></i>
                                    </c:otherwise>
                                </c:choose>
                                ${c.categoryName}
                            </a>
                        </c:forEach>
                        </div>
                </div>
            </div>
        </div>
        
        <c:if test="${sessionScope.account.role == 1}">
        <div style="background-color: #e9ecef; padding: 15px; text-align: center; border-bottom: 2px solid #ccc;">
            <form action="updatePromo" method="POST" style="display: flex; justify-content: center; align-items: center; gap: 10px;">
                <b style="color: #d32f2f;">Admin Cài Đặt Thông Báo:</b>
                <input type="text" name="txtPromo" value="${promoMsg}" placeholder="Nhập thông báo khuyến mãi vào đây..." style="width: 50%; padding: 8px; border-radius: 4px; border: 1px solid #aaa;">
                <button type="submit" style="padding: 8px 20px; background-color: #28a745; color: white; border: none; border-radius: 4px; font-weight: bold; cursor: pointer;">Cập Nhật Ngay</button>
            </form>
        </div>
    </c:if>

    <style>
        .ticker-wrap { width: 100%; background-color: #ffffff; padding: 10px 0; overflow: hidden; white-space: nowrap; box-sizing: border-box; border-bottom: 2px solid #ffeeba; }
        .ticker-content { display: inline-block; animation: ticker 40s linear infinite; font-size: 15px; }
        .ticker-content:hover { animation-play-state: paused; /* Rê chuột vào thì chữ dừng lại cho dễ đọc */ }
        @keyframes ticker {
            0%   { transform: translate3d(100%, 0, 0); }
            100% { transform: translate3d(-100%, 0, 0); }
        }
        .ticker-item { margin-right: 60px; font-weight: bold; }
        .promo-text { color: #d32f2f; }
        .order-text { color: #0056b3; }
        
    </style>

    <div class="ticker-wrap">
        <div class="ticker-content">
            <span class="ticker-item promo-text">📢 THÔNG BÁO: ${promoMsg}</span>

            <c:forEach items="${recentOrders}" var="ro">
                <span class="ticker-item order-text">
                    🎉 Khách hàng <b>${ro.customerName}</b> vừa mua thành công đơn hàng <fmt:formatNumber value="${ro.totalAmount}" pattern="#,###"/> VNĐ!
                </span>
            </c:forEach>
        </div>
    </div>
            <c:if test="${not empty message}">
                <div id="myToast" class="toast-success">
                    <span>${message}</span>
                    <span class="toast-close" onclick="closeToast()">✖</span> </div>
            </c:if>
<div class="container">
            <div class="sidebar">
                <c:forEach items="${listCategories}" var="c">
                    <a href="product?action=category&id=${c.categoryID}">
                        <c:choose>
                            <c:when test="${c.categoryName == 'Máy Tính Xách Tay'}">
                                <i class="fa-solid fa-laptop" style="width: 20px; text-align: center;"></i>
                            </c:when>
                            <c:when test="${c.categoryName == 'Điện Thoại'}">
                                <i class="fa-solid fa-mobile-screen" style="width: 20px; text-align: center;"></i>
                            </c:when>
                            <c:when test="${c.categoryName == 'Máy Tính Bảng'}">
                                <i class="fa-solid fa-tablet-screen-button" style="width: 20px; text-align: center;"></i>
                            </c:when>
                            <c:when test="${c.categoryName == 'Linh Kiện Máy Tính'}">
                                <i class="fa-solid fa-microchip" style="width: 20px; text-align: center;"></i>
                            </c:when>
                            <c:when test="${c.categoryName == 'Phụ Kiện'}">
                                <i class="fa-solid fa-headphones" style="width: 20px; text-align: center;"></i>
                            </c:when>
                            <c:otherwise>
                                <i class="fa-solid fa-box-open" style="width: 20px; text-align: center;"></i>
                            </c:otherwise>
                        </c:choose>
                        ${c.categoryName}
                    </a>
                </c:forEach>
            </div>

            <div class="main-content">
                <c:forEach items="${listProducts}" var="p">
                    <div class="product-card">
                        <c:if test="${p.discount > 0}">
                            <div class="sale-badge">Giảm ${p.discount}%</div>
                        </c:if>
                        <c:if test="${true}"> 
                            <div class="installment-badge">Trả góp 0%</div>
                        </c:if>

                        <a href="product?action=detail&id=${p.productID}" class="product-link">
                            <img src="${p.imageUrl}" alt="${p.productName}">
                            <h4>${p.productName}</h4>
                            <div class="price-container">
                                <c:choose>
                                    <c:when test="${p.discount > 0}">
                                        <span class="new-price"><fmt:formatNumber value="${p.salePrice}" pattern="#,###"/> đ</span>
                                        <span class="old-price"><fmt:formatNumber value="${p.price}" pattern="#,###"/> đ</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="new-price"><fmt:formatNumber value="${p.price}" pattern="#,###"/> đ</span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </a> 

                        <c:if test="${sessionScope.account.role == 1}">
                            <hr style="border: 0.5px solid #eee; margin: 10px 0; width: 100%;">
                            <div style="display: flex; justify-content: space-between; gap: 5px; margin-bottom: 8px; position: relative; z-index: 10;">
                                <a href="product?action=edit&id=${p.productID}" style="flex: 1; text-align: center; background-color: #007bff; color: white; padding: 6px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold;">✏️ Sửa</a>
                                <a href="product?action=delete&id=${p.productID}" onclick="return confirm('Bạn có chắc chắn muốn xóa sản phẩm này?');" style="flex: 1; text-align: center; background-color: #dc3545; color: white; padding: 6px; border-radius: 4px; text-decoration: none; font-size: 12px; font-weight: bold;">🗑️ Xóa</a>
                            </div>
                            <form action="product" method="POST" style="background: #fff3cd; padding: 5px; border-radius: 5px; display: flex; justify-content: space-between; align-items: center; border: 1px solid #ffeeba; position: relative; z-index: 10;">
                                <input type="hidden" name="action" value="setDiscount">
                                <input type="hidden" name="id" value="${p.productID}">
                                <input type="number" name="discount" value="${p.discount}" min="0" max="100" style="width: 45px; padding: 2px; font-size: 12px;">
                                <button type="submit" style="background: #ffc107; color: #000; border: none; padding: 4px 8px; border-radius: 3px; cursor: pointer; font-weight: bold; font-size: 11px;">Lưu</button>
                            </form>
                        </c:if>
                    </div>
                </c:forEach>

                <c:if test="${empty listProducts}">
                    <p style="text-align: center; width: 100%; color: white; font-size: 18px; font-weight: bold; margin-top: 50px;">
                        Không tìm thấy sản phẩm nào!
                    </p>
                </c:if>
            </div>
    </div> 

        <div class="footer">
            <div class="footer-container">
                <div class="footer-col">
                    <h3>Tổng đài hỗ trợ</h3>
                    <p>Gọi mua hàng: <b>1800.2097</b> (7:30 - 22:00)</p>
                    <p>Khiếu nại: <b>1800.2063</b> (8:00 - 21:30)</p>
                    <p>Bảo hành: <b>1800.2064</b> (8:00 - 21:00)</p>
                    <div class="social-links">
                        <a href="#"><i class="fa-brands fa-facebook-f"></i></a>
                        <a href="#"><i class="fa-brands fa-youtube"></i></a>
                        <a href="#"><i class="fa-brands fa-instagram"></i></a>
                        <a href="#"><i class="fa-brands fa-tiktok"></i></a>
                    </div>
                </div>

                <div class="footer-col">
                    <h3>Thông tin chính sách</h3>
                    <ul>
                        <li><a href="#">Mua hàng và thanh toán Online</a></li>
                        <li><a href="#">Chính sách bảo hành chính hãng</a></li>
                        <li><a href="#">Tra cứu hóa đơn điện tử</a></li>
                        <li><a href="#">Chính sách khui hộp sản phẩm</a></li>
                    </ul>
                </div>

                <div class="footer-col">
                    <h3>Dịch vụ & Ưu đãi</h3>
                    <ul>
                        <li><a href="#">Chính sách ưu đãi Smember</a></li>
                        <li><a href="#">Dịch vụ bảo hành mở rộng</a></li>
                        <li><a href="#">Ưu đãi dành cho học sinh - sinh viên</a></li>
                        <li><a href="#">Hệ thống cửa hàng toàn quốc</a></li>
                    </ul>
                </div>

                <div class="footer-col">
                    <h3>Đơn vị chủ quản</h3>
                    <p> Phi Long Tech - Giả lập Project</p>
                    <p> Đại học IT - Khoa Lập Trình Web</p>
                    <p> Email: admin@philongfake.vn</p>
                    <p> <i>"Học code không khó, chỉ cần kiên trì!"</i></p>
                </div>
            </div>

            <div class="footer-bottom">
                &copy; 2026 Bản quyền thuộc về Phi Long Fake Store. Được xây dựng bởi <b>${sessionScope.account.customerName != null ? sessionScope.account.customerName : 'Developer'}</b> 🚀
            </div>
        </div>

        <script>
            // JS ĐÃ ĐƯỢC VÁ LỖI LOGIC
            const btnDanhMuc = document.getElementById('btn-danhmuc');
            const menuDanhMuc = document.getElementById('menu-danhmuc');
            const overlay = document.getElementById('cps-overlay');

            btnDanhMuc.addEventListener('click', function(e) {
                // Kiểm tra bằng getComputedStyle để chính xác 100%
                const isHidden = window.getComputedStyle(menuDanhMuc).display === 'none';
                if (isHidden) {
                    menuDanhMuc.style.display = 'flex';
                    overlay.style.display = 'block';
                } else {
                    menuDanhMuc.style.display = 'none';
                    overlay.style.display = 'none';
                }
            });

            overlay.addEventListener('click', function() {
                menuDanhMuc.style.display = 'none';
                overlay.style.display = 'none';
            });
            
            menuDanhMuc.addEventListener('click', function(e) {
                e.stopPropagation();
            });

            function closeToast() {
                const toast = document.getElementById("myToast");
                if (toast) {
                    toast.classList.add("toast-hide");
                    setTimeout(() => { toast.style.display = "none"; }, 500);
                }
            }
        </script>
    </body>
</html>
