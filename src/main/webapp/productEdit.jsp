<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Chỉnh sửa sản phẩm - Phi Long Store</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background: linear-gradient(90deg, #ff4b8b 0%, #d70018 100%);
                background-attachment: fixed;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                margin: 0; padding: 20px;
                display: flex; justify-content: center; align-items: center;
                min-height: 100vh;
            }
            .edit-container {
                background: white;
                width: 500px;
                padding: 30px;
                border-radius: 15px;
                box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            }
            .edit-container h2 {
                color: #d70018;
                text-align: center;
                margin-bottom: 25px;
                text-transform: uppercase;
                font-weight: 800;
            }
            .form-group { margin-bottom: 15px; }
            .form-group label {
                display: block;
                font-weight: bold;
                margin-bottom: 5px;
                color: #555;
            }
            .form-group input, .form-group select, .form-group textarea {
                width: 100%;
                padding: 10px;
                border: 1px solid #ddd;
                border-radius: 8px;
                box-sizing: border-box;
                font-size: 14px;
            }
            .form-group textarea { height: 80px; resize: none; }
            
            .btn-group {
                display: flex;
                gap: 10px;
                margin-top: 20px;
            }
            .btn-save {
                flex: 2;
                background: #d70018;
                color: white;
                border: none;
                padding: 12px;
                border-radius: 8px;
                font-weight: bold;
                cursor: pointer;
                transition: 0.3s;
            }
            .btn-save:hover { background: #b70014; transform: translateY(-2px); }
            
            .btn-back {
                flex: 1;
                background: #f3f4f6;
                color: #555;
                text-align: center;
                text-decoration: none;
                padding: 12px;
                border-radius: 8px;
                font-weight: bold;
                font-size: 14px;
                line-height: normal;
            }
            .btn-back:hover { background: #e5e7eb; }
            
            .img-preview {
                width: 100px; height: 100px;
                object-fit: contain;
                display: block;
                margin: 10px auto;
                border: 1px solid #eee;
                padding: 5px;
                border-radius: 10px;
            }
        </style>
    </head>
    <body>
        <div class="edit-container">
            <h2>✏️ Sửa sản phẩm</h2>
            
            <form action="product" method="POST">
                <input type="hidden" name="action" value="update_product">
                
                <input type="hidden" name="txtID" value="${product.productID}">

                <div class="form-group">
                    <label>Tên sản phẩm:</label>
                    <input type="text" name="txtName" value="${product.productName}" required>
                </div>

                <div class="form-group">
                    <label>Giá tiền (VNĐ):</label>
                    <input type="number" name="txtPrice" value="${product.price}" required>
                </div>

                <div class="form-group">
                    <label>Danh mục:</label>
                    <select name="cboCategory">
                        <c:forEach items="${listCategories}" var="c">
                            <option value="${c.categoryID}" ${c.categoryID == product.categoryID ? 'selected' : ''}>
                                ${c.categoryName}
                            </option>
                        </c:forEach>
                    </select>
                </div>

                <div class="form-group">
                    <label>Đường dẫn ảnh (URL):</label>
                    <input type="text" name="txtImage" value="${product.imageUrl}" required>
                    <img src="${product.imageUrl}" class="img-preview" alt="Preview">
                </div>

                <div class="form-group">
                    <label>Mô tả chi tiết:</label>
                    <textarea name="txtDesc">${product.description}</textarea>
                </div>

                <div class="btn-group">
                    <a href="product?action=home" class="btn-back">Quay lại</a>
                    <button type="submit" class="btn-save">Lưu thay đổi</button>
                </div>
            </form>
        </div>
    </body>
</html>