<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <title>${productDetail.productName} - Phi Long Store</title>
        <style>
            body { background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%); background-attachment: fixed; background-size: cover; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 0; }
            .cps-header-wrapper { background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%); position: sticky; top: 0; z-index: 1000; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
            .cps-topbar { background-color: transparent; color: white; font-size: 12px; display: flex; justify-content: center; gap: 25px; padding: 6px 0; }
            .cps-topbar span { display: flex; align-items: center; gap: 5px; }
            .cps-header { padding: 10px 0 15px 0; display: flex; justify-content: center; }
            .cps-header-container { width: 1200px; display: flex; align-items: center; justify-content: space-between; gap: 15px; position: relative; }
            .cps-logo img { height: 40px; }
            .cps-btn { background-color: rgba(255, 255, 255, 0.2); color: white; border-radius: 10px; padding: 8px 12px; display: flex; align-items: center; gap: 8px; font-size: 13px; cursor: pointer; text-decoration: none; border: none; white-space: nowrap; }
            .cps-search { flex: 1; display: flex; background: white; border-radius: 25px; padding: 5px 15px; align-items: center; max-width: 600px; }
            .cps-search input { border: none; outline: none; width: 100%; padding: 8px 0; font-size: 14px; }
            .cps-search button { background: none; border: none; cursor: pointer; color: #555; font-size: 18px; padding-right: 10px; }
            .cps-cart { display: flex; align-items: center; color: white; text-decoration: none; gap: 8px; font-size: 13px; position: relative; }
            .cps-cart i { font-size: 26px; }
            .cps-cart-badge { background: #ffb416; color: #333; border-radius: 50%; width: 18px; height: 18px; display: flex; justify-content: center; align-items: center; font-size: 11px; font-weight: bold; position: absolute; top: -5px; right: -8px; }

            .user-info { display: flex; flex-direction: column; align-items: center; gap: 2px; }
            .user-link { background: rgba(255,255,255,0.2); color: white; padding: 5px 12px; border-radius: 8px; text-decoration: none; font-size: 12px; display: flex; align-items: center; gap: 6px; font-weight: bold; }
            .user-link:hover { background: rgba(255,255,255,0.3); }
            .logout-link { color: #ffe6e6; font-size: 10px; text-decoration: none; font-weight: bold; }
            .logout-link:hover { color: white; text-decoration: underline; }

            .cps-overlay { position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.6); z-index: 999; display: none; }
            .cps-category-menu { position: absolute; top: 100%; left: 0; width: 280px; background: white; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); display: none; flex-direction: column; padding: 10px 0; z-index: 1001; margin-top: 15px; }
            .cps-category-menu a { padding: 12px 20px; color: #333; text-decoration: none; font-size: 14px; font-weight: 600; display: flex; align-items: center; gap: 15px; }
            .cps-category-menu a:hover { color: #d70018; background-color: #f3f4f6; }

            .detail-container { max-width: 1100px; margin: 30px auto; background: white; padding: 30px; border-radius: 15px; box-shadow: 0 5px 25px rgba(0,0,0,0.2); display: flex; gap: 50px; }
            .product-image-box { flex: 1; text-align: center; }
            .product-image-box img { max-width: 100%; border-radius: 10px; }
            .product-info-box { flex: 1.2; }
            .product-info-box h1 { color: #333; font-size: 26px; margin: 0 0 15px 0; }
            .detail-price { font-size: 28px; color: #d70018; font-weight: 800; margin: 15px 0; }
            .detail-desc { line-height: 1.7; color: #555; background: #f9f9f9; padding: 20px; border-radius: 10px; margin-bottom: 25px; }
            .btn-buy-now { display: inline-block; padding: 15px 40px; background: linear-gradient(to right, #e50019, #b20011); color: white; text-decoration: none; border-radius: 10px; font-size: 18px; font-weight: bold; text-transform: uppercase; transition: 0.3s; width: 100%; text-align: center; box-sizing: border-box; }
            .btn-buy-now:hover { transform: translateY(-3px); box-shadow: 0 5px 15px rgba(215, 0, 24, 0.3); }

            /* CHUẨN FOOTER NHƯ HÌNH MẪU */
            .footer { background-color: white; color: #444; padding: 40px 0 0 0; margin-top: 50px; border-top: 1px solid #eee; }
            .footer-container { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(4, 1fr); gap: 30px; padding: 0 20px 40px 20px; }
            .footer-col h3 { color: #d70018; font-size: 16px; text-transform: uppercase; margin-bottom: 20px; font-weight: bold; border-bottom: 2px solid #d70018; padding-bottom: 10px; display: inline-block; }
            .footer-col p, .footer-col li { font-size: 14px; line-height: 1.8; margin-bottom: 10px; color: #555; }
            .footer-col ul { list-style: none; padding: 0; margin: 0; }
            .footer-col a { color: #555; text-decoration: none; transition: 0.3s; }
            .footer-col a:hover { color: #d70018; padding-left: 5px; }
            .social-links { display: flex; gap: 10px; margin-top: 15px; }
            .social-links a { width: 35px; height: 35px; background: #f3f4f6; display: flex; justify-content: center; align-items: center; border-radius: 50%; color: #d70018; font-size: 16px; transition: 0.3s; }
            .social-links a:hover { background: #d70018; color: white; }
            .footer-bottom { background-color: #f8f9fa; color: #888; text-align: center; padding: 20px 0; font-size: 13px; border-top: 1px solid #eee; }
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
                    <a href="product?action=home" class="cps-logo"><img src="https://philong.com.vn/template/2018/images/philong.png"></a>
                    <div class="cps-btn" id="btn-danhmuc"><i class="fa-solid fa-table-cells-large"></i> Danh mục</div>
                    <form action="product" method="GET" class="cps-search">
                        <input type="hidden" name="action" value="search">
                        <button type="submit"><i class="fa-solid fa-magnifying-glass"></i></button>
                        <input type="text" name="txtSearch" placeholder="Bạn muốn tìm sản phẩm gì hôm nay?..." required>
                    </form>
                    <a href="cart?action=view" class="cps-cart">Giỏ hàng 
                        <div style="position: relative;"><i class="fa-solid fa-cart-shopping"></i>
                            <c:if test="${not empty sessionScope.cart.lineItemList}"><span class="cps-cart-badge">${sessionScope.cart.lineItemList.size()}</span></c:if>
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
                            <c:otherwise><a href="login.jsp" class="cps-btn">Đăng nhập <i class="fa-regular fa-circle-user"></i></a></c:otherwise>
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

        <div class="detail-container">
            <c:if test="${not empty productDetail}">
                <div class="product-image-box"><img src="${productDetail.imageUrl}"></div>
                <div class="product-info-box">
                    <h1>${productDetail.productName}</h1>
                    <div class="detail-price">
                        <c:choose>
                            <c:when test="${productDetail.discount > 0}">
                                <fmt:formatNumber value="${productDetail.salePrice}" pattern="#,###"/> đ
                                <span style="font-size: 16px; color: #777; text-decoration: line-through; font-weight: normal; margin-left: 10px;">
                                    <fmt:formatNumber value="${productDetail.price}" pattern="#,###"/> đ
                                </span>
                            </c:when>
                            <c:otherwise><fmt:formatNumber value="${productDetail.price}" pattern="#,###"/> đ</c:otherwise>
                        </c:choose>
                    </div>
                    <h3><i class="fa-solid fa-circle-info" style="color:#d70018;"></i> Đặc điểm nổi bật:</h3>
                    <div class="detail-desc">${productDetail.description}</div>
                    <a href="cart?action=add&id=${productDetail.productID}" class="btn-buy-now">🛒 MUA NGAY (Giao tận nơi)</a>
                    <div style="margin-top: 20px;"><a href="product?action=home" style="color:#666; text-decoration:none;"><i class="fa-solid fa-arrow-left"></i> Quay lại trang chủ</a></div>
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
            const btn = document.getElementById('btn-danhmuc');
            const menu = document.getElementById('menu-danhmuc');
            const overlay = document.getElementById('cps-overlay');
            btn.onclick = () => { menu.style.display = 'flex'; overlay.style.display = 'block'; };
            overlay.onclick = () => { menu.style.display = 'none'; overlay.style.display = 'none'; };
        </script>
    </body>
</html>