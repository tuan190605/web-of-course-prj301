<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <title>Giỏ hàng - Phi Long Store</title>
        <style>
            /* --- CSS CHUNG & BACKGROUND --- */
            body { 
                background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%);
                background-attachment: fixed;
                background-size: cover;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0; padding: 0; 
            }

            /* --- HEADER & NAVBAR --- */
            .cps-header-wrapper {
                background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%);
                position: sticky; top: 0; z-index: 1000;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }
            .cps-topbar {
                background-color: transparent; color: white; font-size: 12px;
                display: flex; justify-content: center; gap: 25px; padding: 6px 0;
            }
            .cps-topbar span { display: flex; align-items: center; gap: 5px; }
            .cps-header { padding: 10px 0 15px 0; display: flex; justify-content: center; }
            .cps-header-container { width: 1200px; display: flex; align-items: center; justify-content: space-between; gap: 15px; position: relative; }
            .cps-logo img { height: 40px; }
            .cps-btn {
                background-color: rgba(255, 255, 255, 0.2); color: white;
                border-radius: 10px; padding: 8px 12px; display: flex;
                align-items: center; gap: 8px; font-size: 13px; cursor: pointer;
                text-decoration: none; border: none; white-space: nowrap;
            }
            .cps-search { flex: 1; display: flex; background: white; border-radius: 10px; padding: 5px 15px; align-items: center; max-width: 500px; }
            .cps-search input { border: none; outline: none; width: 100%; padding: 8px 0; font-size: 14px; }
            .cps-search button { background: none; border: none; cursor: pointer; color: #555; font-size: 18px; padding-right: 10px; }
            
            .cps-cart { display: flex; align-items: center; color: white; text-decoration: none; gap: 8px; font-size: 13px; position: relative; }
            .cps-cart i { font-size: 26px; }
            .cps-cart-badge { background: #ffb416; color: #333; border-radius: 50%; width: 18px; height: 18px; display: flex; justify-content: center; align-items: center; font-size: 11px; font-weight: bold; position: absolute; top: -5px; right: -8px; }

            /* TÀI KHOẢN */
            .cps-account-group { display: flex; align-items: center; gap: 10px; }
            .user-info { display: flex; flex-direction: column; align-items: center; gap: 2px; }
            .user-link { background: rgba(255,255,255,0.2); color: white; padding: 5px 12px; border-radius: 8px; text-decoration: none; font-size: 12px; display: flex; align-items: center; gap: 6px; font-weight: bold; transition: 0.3s; }
            .user-link:hover { background: rgba(255,255,255,0.3); }
            .logout-link { color: #ffe6e6; font-size: 10px; text-decoration: none; font-weight: bold; }
            .logout-link:hover { color: white; text-decoration: underline; }

            /* DROPDOWN MENU */
            .cps-overlay { position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.6); z-index: 999; display: none; }
            .cps-category-menu {
                position: absolute; top: 100%; left: 0; width: 280px;
                background: white; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.2);
                display: none; flex-direction: column; padding: 10px 0; z-index: 1001; margin-top: 15px;
            }
            .cps-category-menu a { padding: 12px 20px; color: #333; text-decoration: none; font-size: 14px; font-weight: 600; display: flex; align-items: center; gap: 15px; }
            .cps-category-menu a:hover { color: #d70018; background-color: #f3f4f6; }

            /* GIỎ HÀNG CONTENT */
            .container { max-width: 1200px; margin: 30px auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 5px 20px rgba(0,0,0,0.2); }
            h2 { color: #d70018; text-transform: uppercase; font-weight: 800; border-bottom: 2px solid #eee; padding-bottom: 15px; margin-bottom: 25px; }

            table { width: 100%; border-collapse: collapse; margin-bottom: 20px; }
            th { background-color: #f9f9f9; padding: 15px; border-bottom: 2px solid #eee; text-align: center; color: #555; }
            td { padding: 15px; border-bottom: 1px solid #eee; text-align: center; vertical-align: middle; }
            td img { width: 70px; height: 70px; object-fit: contain; }

            .qty-btn { text-decoration: none; padding: 5px 12px; background: #f3f4f6; color: #333; border: 1px solid #ddd; border-radius: 5px; font-weight: bold; }
            .qty-btn:hover { background: #e5e7eb; }
            .btn-remove { color: #d70018; text-decoration: none; font-size: 18px; transition: 0.3s; }
            .btn-remove:hover { transform: scale(1.2); }
            .total-row { font-size: 20px; font-weight: 800; color: #d70018; text-align: right; padding-top: 20px; }

            /* CHECKOUT FORM */
            .checkout-section { background: #fdf2f2; padding: 25px; border-radius: 12px; border: 1px solid #ffcccc; margin-top: 40px; }
            .form-group { margin-bottom: 15px; }
            .form-group label { display: block; font-weight: bold; margin-bottom: 8px; color: #444; }
            .form-group input, .form-group textarea { width: 100%; padding: 12px; border: 1px solid #ddd; border-radius: 8px; box-sizing: border-box; }
            .btn-checkout { background: linear-gradient(to right, #e50019, #b20011); color: white; padding: 15px; font-size: 18px; border: none; cursor: pointer; width: 100%; border-radius: 10px; font-weight: bold; margin-top: 20px; transition: 0.3s; }
            .btn-checkout:hover { transform: translateY(-2px); box-shadow: 0 5px 15px rgba(215,0,24,0.3); }

            /* FOOTER */
            .footer { background-color: white; color: #444; padding: 40px 0 0 0; margin-top: 50px; border-top: 5px solid #d70018; }
            .footer-container { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(4, 1fr); gap: 30px; padding: 0 20px 40px 20px; }
            .footer-col h3 { color: #d70018; font-size: 16px; margin-bottom: 20px; text-transform: uppercase; font-weight: bold; border-bottom: 2px solid #d70018; padding-bottom: 10px; display: inline-block; }
            .footer-col ul { list-style: none; padding: 0; margin: 0; }
            .footer-col li, .footer-col p { font-size: 14px; margin-bottom: 10px; line-height: 1.8; color: #555; }
            .footer-col a { color: #555; text-decoration: none; transition: 0.3s; }
            .footer-col a:hover { color: #d70018; padding-left: 5px; }
            .social-links { display: flex; gap: 10px; margin-top: 15px; }
            .social-links a { width: 35px; height: 35px; background: #f3f4f6; display: flex; justify-content: center; align-items: center; border-radius: 50%; color: #d70018; font-size: 16px; transition: 0.3s; }
            .social-links a:hover { background: #d70018; color: white; }
            .footer-bottom { background-color: #f8f9fa; color: #888; text-align: center; padding: 20px 0; font-size: 12px; border-top: 1px solid #eee; }
        </style>
    </head>
    <body>
        <div id="cps-overlay" class="cps-overlay"></div>

        <div class="cps-header-wrapper">
            <div class="cps-topbar">
                <span><i class="fa-solid fa-medal"></i> Chính hãng - Xuất VAT đầy đủ</span>
                <span><i class="fa-solid fa-truck-fast"></i> Giao nhanh đơn 300k</span>
                <span><i class="fa-solid fa-arrows-rotate"></i> Thu cũ giá ngon</span>
                <span><i class="fa-solid fa-money-check-dollar"></i> Trả góp - Lãi suất 0%</span>
                <span><i class="fa-solid fa-phone-volume"></i> 1800 2097</span>
            </div>
            <div class="cps-header">
                <div class="cps-header-container">
                    <a href="product?action=home" class="cps-logo">
                        <img src="https://philong.com.vn/template/2018/images/philong.png" alt="Logo">
                    </a>
                    
                    <div class="cps-btn" id="btn-danhmuc" style="cursor: pointer;">
                        <i class="fa-solid fa-table-cells-large"></i> Danh mục
                    </div>
                    
                    <form action="product" method="GET" class="cps-search">
                        <input type="hidden" name="action" value="search">
                        <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
                        <input type="text" name="txtSearch" placeholder="Tiếp tục tìm sản phẩm..." required>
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
                                <div class="user-info">
                                    <a href="order?action=history" class="user-link"><i class="fa-solid fa-circle-user" style="font-size: 18px;"></i> Chào, ${sessionScope.account.customerName}</a>
                                    <a href="logout" class="logout-link">Đăng xuất</a>
                                </div>
                            </c:when>
                            <c:otherwise>
                                <a href="login.jsp" class="cps-btn">Đăng nhập <i class="fa-regular fa-circle-user"></i></a>
                            </c:otherwise>
                        </c:choose>
                    </div>

                    <div class="cps-category-menu" id="menu-danhmuc">
                        <c:forEach items="${listCategories}" var="c">
                            <a href="product?action=category&id=${c.categoryID}">
                                <i class="fa-solid fa-mobile-screen"></i> ${c.categoryName}
                            </a>
                        </c:forEach>
                    </div>
                </div>
            </div>
        </div>

        <div class="container">
            <h2>🛒 Giỏ hàng của bạn</h2>

            <c:if test="${empty sessionScope.cart.lineItemList}">
                <div style="text-align: center; padding: 50px 0;">
                    <img src="https://cdn-icons-png.flaticon.com/512/11329/11329060.png" width="150" style="opacity: 0.5;">
                    <p style="font-size: 18px; color: #666; margin-top: 20px;">Giỏ hàng của bạn đang trống!</p>
                    <a href="product?action=home" class="cps-btn" style="background: #d70018; display: inline-flex; margin-top: 10px; color: white;">TIẾP TỤC MUA SẮM</a>
                </div>
            </c:if>

            <c:if test="${not empty sessionScope.cart.lineItemList}">
                <table>
                    <thead>
                        <tr>
                            <th>ẢNH</th>
                            <th>SẢN PHẨM</th>
                            <th>ĐƠN GIÁ</th>
                            <th>SỐ LƯỢNG</th>
                            <th>THÀNH TIỀN</th>
                            <th>XÓA</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach items="${sessionScope.cart.lineItemList}" var="item">
                            <tr>
                                <td><img src="${item.product.imageUrl}"></td>
                                <td style="text-align: left; font-weight: bold;">${item.product.productName}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${item.product.discount > 0}">
                                            <div style="color: #d70018; font-weight: bold;"><fmt:formatNumber value="${item.product.salePrice}" pattern="#,###"/> đ</div>
                                            <div style="color: #707070; text-decoration: line-through; font-size: 12px;"><fmt:formatNumber value="${item.product.price}" pattern="#,###"/> đ</div>
                                        </c:when>
                                        <c:otherwise>
                                            <fmt:formatNumber value="${item.product.price}" pattern="#,###"/> đ
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div style="display: flex; align-items: center; justify-content: center; gap: 10px;">
                                        <a href="cart?action=update&id=${item.product.productID}&quantity=${item.quantity - 1}" class="qty-btn">-</a>
                                        <span style="font-weight: 800;">${item.quantity}</span>
                                        <a href="cart?action=update&id=${item.product.productID}&quantity=${item.quantity + 1}" class="qty-btn">+</a>
                                    </div>
                                </td>
                                <td style="font-weight: bold; color: #d70018;"><fmt:formatNumber value="${item.total}" pattern="#,###"/> đ</td>
                                <td>
                                    <a href="cart?action=remove&id=${item.product.productID}" class="btn-remove" onclick="return confirm('Xóa sản phẩm này?');"><i class="fa-solid fa-trash-can"></i></a>
                                </td>
                            </tr>
                        </c:forEach>
                        <tr>
                            <td colspan="4" class="total-row">TỔNG CỘNG THANH TOÁN:</td>
                            <td colspan="2" class="total-row" style="text-align: center;">
                                <fmt:formatNumber value="${sessionScope.cart.totalAmount}" pattern="#,###"/> đ
                            </td>
                        </tr>
                    </tbody>
                </table>

                <div class="checkout-section">
                    <h3 style="color: #d70018;"><i class="fa-solid fa-truck-fast"></i> THÔNG TIN GIAO HÀNG</h3>
                    <form action="cart" method="POST">
                        <input type="hidden" name="action" value="checkout">
                        <div class="form-group">
                            <label>Họ và Tên người nhận:</label>
                            <input type="text" name="txtName" value="${sessionScope.account.customerName}" required readonly style="background: #f0f0f0;">
                        </div>
                        <div class="form-group">
                            <label>Số điện thoại liên hệ (*):</label>
                            <input type="text" name="txtPhone" value="${sessionScope.account.customerPhone}" required>
                        </div>
                        <div class="form-group">
                            <label>Địa chỉ nhận hàng (*):</label>
                            <input type="text" name="txtAddress" value="${sessionScope.account.customerAddress}" required>
                        </div>
                        <div class="form-group">
                            <label>Ghi chú đơn hàng:</label>
                            <textarea name="txtNote" rows="2" placeholder="Ví dụ: Giao giờ hành chính..."></textarea>
                        </div>
                        
                        <div style="background: white; padding: 15px; border-radius: 8px; margin-top: 15px;">
                            <label style="font-weight: bold; color: #d70018;">💳 PHƯƠNG THỨC THANH TOÁN:</label><br>
                            <input type="radio" name="payMethod" value="cash" checked id="c1"> <label for="c1" style="display:inline; font-weight: normal;">Tiền mặt (COD)</label> 
                            <input type="radio" name="payMethod" value="banking" id="c2" style="margin-left: 20px;"> <label for="c2" style="display:inline; font-weight: normal;">Chuyển khoản QR</label>
                        </div>

                        <button type="submit" class="btn-checkout">XÁC NHẬN CHỐT ĐƠN</button>
                    </form>
                </div>
            </c:if>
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
                    <p>Phi Long Tech - Giả lập Project</p>
                    <p>Đại học IT - Khoa Lập Trình Web</p>
                    <p>Email: admin@philongfake.vn</p>
                    <p><i>"Học code không khó, chỉ cần kiên trì!"</i></p>
                </div>
            </div>
            <div class="footer-bottom">
                &copy; 2026 Bản quyền thuộc về Phi Long Fake Store. Được xây dựng bởi <b>${sessionScope.account.customerName != null ? sessionScope.account.customerName : 'Hoàng Xuân Anh Tuấn'}</b> 🚀
            </div>
        </div>

        <script>
            document.addEventListener("DOMContentLoaded", function() {
                const btnDanhMuc = document.getElementById('btn-danhmuc');
                const menuDanhMuc = document.getElementById('menu-danhmuc');
                const overlay = document.getElementById('cps-overlay');

                if(btnDanhMuc && menuDanhMuc && overlay) {
                    btnDanhMuc.addEventListener('click', function(e) {
                        e.preventDefault();
                        if (menuDanhMuc.style.display === 'flex') {
                            menuDanhMuc.style.display = 'none';
                            overlay.style.display = 'none';
                        } else {
                            menuDanhMuc.style.display = 'flex';
                            overlay.style.display = 'block';
                        }
                    });

                    overlay.addEventListener('click', function() {
                        menuDanhMuc.style.display = 'none';
                        overlay.style.display = 'none';
                    });
                }
            });
        </script>
    </body>
</html>