/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlller;

import dao.CategoryDB;
import dao.OrderDB;
import dao.ProductDB;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Category;
import model.Order;
import model.Product;
/**
 *
 * @author Acer
 */
@WebServlet(name = "ProductServlet", urlPatterns = {"/product"})
public class ProductServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");
        ProductDB productDB = new ProductDB();
        CategoryDB categoryDB = new CategoryDB();

        String action = request.getParameter("action");
        if (action == null || action.isEmpty()) {
            action = "home";
        }

        List<Category> listCategories = categoryDB.getAllCategories();
        request.setAttribute("listCategories", listCategories);

        try {
            switch (action) {
                case "home":
                    List<Product> listAllProducts = productDB.getAllProducts();
                    request.setAttribute("listProducts", listAllProducts);
                    List<Order> recentOrders = OrderDB.getRecentOrders();
                    request.setAttribute("recentOrders", recentOrders);
                    String promoMsg = (String) getServletContext().getAttribute("promoMessage");
                    if (promoMsg == null || promoMsg.isEmpty()) {
                        promoMsg = "Chào mừng bạn đến với cửa hàng! Đang có rất nhiều ưu đãi hấp dẫn!"; 
                    }
                    request.setAttribute("promoMsg", promoMsg);
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    break;

                case "search":
                    String keyword = request.getParameter("txtSearch");           
                    List<Product> listSearch = productDB.searchProducts(keyword);
                    
                    request.setAttribute("listProducts", listSearch);
                    request.setAttribute("searchKeyword", keyword);        
                    request.getRequestDispatcher("searchResult.jsp").forward(request, response);
                    break;

                case "category":
                    int catId = Integer.parseInt(request.getParameter("id"));
                    List<Product> listByCategory = productDB.getProductsByCategory(catId);
                    
                    request.setAttribute("listProducts", listByCategory);
                    
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                    break;
                case "detail":
                    long id = Long.parseLong(request.getParameter("id"));
                    Product p = productDB.getProductById(id);
                    request.setAttribute("productDetail", p);
                    request.getRequestDispatcher("productDetail.jsp").forward(request, response);
                    break;
                case "setup":
                    request.getRequestDispatcher("productSetup.jsp").forward(request, response);
                    break;

                case "add_product":
                    String pName = request.getParameter("txtName");
                    String pDesc = request.getParameter("txtDesc");
                    int pCatId = Integer.parseInt(request.getParameter("cboCategory"));
                    double pPrice = Double.parseDouble(request.getParameter("txtPrice"));
                    String pImage = request.getParameter("txtImage");
                    Product newProduct = new Product(0, pName, pDesc, pCatId, pPrice, pImage);
                    
                    boolean isAdded = productDB.insertProduct(newProduct);

                    if (isAdded) {
                        request.setAttribute("message", "Thêm sản phẩm thành công!");
                    } else {
                        request.setAttribute("error", "Có lỗi xảy ra khi thêm sản phẩm.");
                    }
                    
                    request.getRequestDispatcher("productSetup.jsp").forward(request, response);
                    break;
                case "setDiscount":
                    long prodId = Long.parseLong(request.getParameter("id"));
                    int discountPercent = Integer.parseInt(request.getParameter("discount"));
                    ProductDB.updateDiscount(prodId, discountPercent);

                    response.sendRedirect("product?action=home");
                    break;
                case "edit":
                    long idEdit = Long.parseLong(request.getParameter("id"));
                    Product pEdit = productDB.getProductById(idEdit);
                    request.setAttribute("product", pEdit); 
                    request.getRequestDispatcher("productEdit.jsp").forward(request, response);
                    break;

                case "update_product":
                    long upId = Long.parseLong(request.getParameter("txtID"));
                    String upName = request.getParameter("txtName");
                    String upDesc = request.getParameter("txtDesc");
                    int upCat = Integer.parseInt(request.getParameter("cboCategory"));
                    double upPrice = Double.parseDouble(request.getParameter("txtPrice"));
                    String upImg = request.getParameter("txtImage");
                    
                    Product upProduct = new Product(upId, upName, upDesc, upCat, upPrice, upImg);
                    productDB.updateProduct(upProduct); 
                    
                    response.sendRedirect("product?action=home");
                    break;

                case "delete":
                    long idDel = Long.parseLong(request.getParameter("id"));
                    productDB.deleteProduct(idDel);
                    
                    response.sendRedirect("product?action=home");
                    break;
                default:
                    response.sendRedirect("product?action=home");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Có lỗi xảy ra trong quá trình xử lý.");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
