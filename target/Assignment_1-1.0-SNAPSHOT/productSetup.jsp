<%-- 
    Document   : productSetup
    Created on : Mar 9, 2026, 9:01:47 PM
    Author     : Acer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Cài đặt Sản phẩm - Thêm mới</title>
        <style>
        body { 
            font-family: Arial, sans-serif; 
            background-color: #f4f4f4; 
            margin: 0;
            padding: 0; 
        }
        .header { 
            background-color: #007bff; 
            padding: 15px 20px; 
            color: white; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            position: relative; 
            width: 100%;
            box-sizing: border-box; 
            top: 0;
            left: 0;
        }
        .header a.btn-back { 
            color: white; 
            text-decoration: none; 
            font-size: 16px; 
            font-weight: bold;
            position: absolute; 
            left: 20px;         
        }
        .header a.btn-back:hover { 
            text-decoration: underline; 
        }
        .header .title { 
            font-size: 24px; 
            font-weight: bold; 
            margin: 0; 
        }

            .container { max-width: 600px; margin: 40px auto; background: white; padding: 30px; box-shadow: 0 0 10px rgba(0,0,0,0.1); border-radius: 8px; }
            h2 { color: #333; text-align: center; border-bottom: 2px solid #eee; padding-bottom: 15px; }

            .form-group { margin-bottom: 20px; }
            .form-group label { display: block; font-weight: bold; margin-bottom: 8px; }
            .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }

            .btn-submit { width: 100%; padding: 12px; background-color: #007bff; color: white; border: none; font-size: 16px; font-weight: bold; border-radius: 4px; cursor: pointer; transition: 0.3s; }
            .btn-submit:hover { background-color: #0056b3; }

            .message { padding: 10px; background-color: #d4edda; color: #155724; border: 1px solid #c3e6cb; margin-bottom: 15px; text-align: center; }
            .error { padding: 10px; background-color: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; margin-bottom: 15px; text-align: center; }
        
        </style>
    </head>
    <body>
        <div class="header">
            <a href="product" class="btn-back">← Về Trang chủ</a>
            <div class="title">QUẢN LÝ SẢN PHẨM</div>
        </div>

        <div class="container">
            <h2>THÊM SẢN PHẨM MỚI</h2>

            <c:if test="${not empty message}"><div class="message">${message}</div></c:if>
            <c:if test="${not empty error}"><div class="error">${error}</div></c:if>

            <form action="product" method="POST">
                <input type="hidden" name="action" value="add_product">

                <div class="form-group">
                    <label>Tên sản phẩm (*):</label>
                    <input type="text" name="txtName" required placeholder="Ví dụ: iPhone 14 Pro Max">
                </div>

                <div class="form-group">
                    <label>Danh mục (*):</label>
                    <select name="cboCategory" required>
                        <option value="">-- Chọn danh mục --</option>
                        <c:forEach items="${listCategories}" var="c">
                            <option value="${c.categoryID}">${c.categoryName}</option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label>Giá tiền (VNĐ) (*):</label>
                    <input type="number" name="txtPrice" required placeholder="Ví dụ: 25000000" min="0">
                </div>

                <div class="form-group">
                    <label>Link hình ảnh (URL):</label>
                    <input type="text" name="txtImage" placeholder="Ví dụ: images/iphone14.jpg hoặc link từ web khác">
                </div>

                <div class="form-group">
                    <label>Mô tả sản phẩm:</label>
                    <textarea name="txtDesc" rows="5" placeholder="Nhập cấu hình, màu sắc, chế độ bảo hành..."></textarea>
                </div>

                <button type="submit" class="btn-submit">LƯU SẢN PHẨM</button>
            </form>
        </div>
    </body>
</html>
