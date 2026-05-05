<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <title>Kết quả tìm kiếm: ${searchKeyword} - Phi Long Store</title>
        <style>
            /* BACKGROUND CHUNG */
            body { background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%); background-attachment: fixed; background-size: cover; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; margin: 0; padding: 0; }

            /* HEADER & NAVBAR */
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

            /* MENU THẢ XUỐNG */
            .cps-overlay { position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(0,0,0,0.6); z-index: 999; display: none; }
            .cps-category-menu { position: absolute; top: 100%; left: 0; width: 280px; background: white; border-radius: 10px; box-shadow: 0 4px 15px rgba(0,0,0,0.2); display: none; flex-direction: column; padding: 10px 0; z-index: 1001; margin-top: 15px; }
            .cps-category-menu a { padding: 12px 20px; color: #333; text-decoration: none; font-size: 14px; font-weight: 600; display: flex; align-items: center; gap: 15px; }
            .cps-category-menu a:hover { color: #d70018; background-color: #f3f4f6; }
            
            /* TÀI KHOẢN */
            .user-info { display: flex; flex-direction: column; align-items: center; gap: 2px; }
            .user-link { background: rgba(255,255,255,0.2); color: white; padding: 5px 12px; border-radius: 8px; text-decoration: none; font-size: 12px; display: flex; align-items: center; gap: 6px; font-weight: bold; }
            .user-link:hover { background: rgba(255,255,255,0.3); }
            .logout-link { color: #ffe6e6; font-size: 10px; text-decoration: none; font-weight: bold; }
            .logout-link:hover { color: white; text-decoration: underline; }

            /* SẢN PHẨM */
            .container { max-width: 1200px; margin: 30px auto; min-height: 500px; }
            .search-result-header { background: white; padding: 20px; border-radius: 10px; margin-bottom: 20px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); font-size: 18px; color: #333; }
            .main-content { display: grid; grid-template-columns: repeat(4, 1fr); gap: 15px; }
            .product-card { background: white; padding: 15px; border-radius: 10px; transition: all 0.3s ease; border: 1px solid #e0e0e0; position: relative; display: flex; flex-direction: column; box-shadow: 0 1px 2px 0 rgba(60,64,67,.1), 0 2px 6px 2px rgba(60,64,67,.15); }
            .product-card:hover { box-shadow: 0 4px 15px rgba(0,0,0,0.15); transform: translateY(-5px); }
            .product-link { text-decoration: none; color: inherit; display: flex; flex-direction: column; height: 100%; }
            .product-card img { width: 100%; height: 160px; object-fit: contain; margin-bottom: 10px; }
            .product-card h4 { font-size: 14px; color: #333; height: 40px; overflow: hidden; display: -webkit-box; -webkit-line-clamp: 2; -webkit-box-orient: vertical; margin: 10px 0; text-align: left; line-height: 1.4; }
            .product-card:hover h4 { color: #d70018; }
            .sale-badge { position: absolute; top: 0; left: 0; background: #d70018; color: white; padding: 4px 10px; border-radius: 5px; font-weight: bold; font-size: 12px; z-index: 2; }
            .price-container { margin-top: auto; display: flex; flex-wrap: wrap; align-items: baseline; gap: 8px; text-align: left; }
            .new-price { color: #d70018; font-weight: bold; font-size: 16px; }
            .old-price { color: #707070; text-decoration: line-through; font-size: 13px; font-weight: 500; }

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
                        <input type="text" name="txtSearch" value="${searchKeyword}" placeholder="Bạn muốn tìm sản phẩm gì hôm nay?..." required>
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

        <div class="container">
            <div class="search-result-header">🔍 Kết quả tìm kiếm cho: <b style="color:#d70018;">"${searchKeyword}"</b></div>
            <div class="main-content">
                <c:forEach items="${listProducts}" var="p">
                    <div class="product-card">
                        <a href="product?action=detail&id=${p.productID}" class="product-link">
                            <c:if test="${p.discount > 0}"><div class="sale-badge">Giảm ${p.discount}%</div></c:if>
                            <img src="${p.imageUrl}" alt="${p.productName}">
                            <h4>${p.productName}</h4>
                            <div class="price-container">
                                <c:choose>
                                    <c:when test="${p.discount > 0}">
                                        <span class="new-price"><fmt:formatNumber value="${p.salePrice}" pattern="#,###"/> đ</span>
                                        <span class="old-price"><fmt:formatNumber value="${p.price}" pattern="#,###"/> đ</span>
                                    </c:when>
                                    <c:otherwise><span class="new-price"><fmt:formatNumber value="${p.price}" pattern="#,###"/> đ</span></c:otherwise>
                                </c:choose>
                            </div>
                        </a>
                        <c:if test="${sessionScope.account.role == 1}">
                            <div style="display: flex; gap: 5px; margin-top: 15px; border-top: 1px solid #eee; padding-top: 10px;">
                                <a href="product?action=edit&id=${p.productID}" style="flex:1; background:#007bff; color:white; text-align:center; padding:5px; border-radius:4px; font-size:11px; text-decoration:none; font-weight:bold;">✏️ Sửa</a>
                                <a href="product?action=delete&id=${p.productID}" onclick="return confirm('Xóa sản phẩm này?');" style="flex:1; background:#dc3545; color:white; text-align:center; padding:5px; border-radius:4px; font-size:11px; text-decoration:none; font-weight:bold;">🗑️ Xóa</a>
                            </div>
                        </c:if>
                    </div>
                </c:forEach>
            </div>
            <c:if test="${empty listProducts}">
                <div style="text-align: center; background: white; padding: 60px; border-radius: 15px; box-shadow: 0 4px 15px rgba(0,0,0,0.1);">
                    <img src="https://cdn-icons-png.flaticon.com/512/6134/6134065.png" width="120" style="opacity: 0.3;">
                    <p style="font-size: 18px; color: #666; margin-top: 20px;">Rất tiếc, không tìm thấy sản phẩm nào!</p>
                    <a href="product?action=home" class="cps-btn" style="background: #d70018; display: inline-flex; margin-top: 15px; color: white;">VỀ TRANG CHỦ</a>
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