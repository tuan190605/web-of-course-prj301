/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controlller;

import dao.CartDB;
import dao.CustomerDB;
import dao.OrderDB;
import dao.ProductDB;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Cart;
import model.Customer;
import model.LineItem;
import model.Product;

/**
 *
 * @author Acer
 */
@WebServlet(name = "ShoppingCartServlet", urlPatterns = {"/cart"})
public class ShoppingCartServlet extends HttpServlet {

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
        
        HttpSession session = request.getSession();
        Customer account = (Customer) session.getAttribute("account");
        
        if (account == null) {
            request.setAttribute("error", "⚠️ Bạn cần Đăng nhập để xem hoặc thêm sản phẩm vào giỏ hàng!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return; 
        }

        int cusId = account.getCustomerID();

        String action = request.getParameter("action");
        if (action == null || action.isEmpty()) {
            action = "view";
        }
        try {
            switch (action) {
                case "add":
                    long productId = Long.parseLong(request.getParameter("id"));
                    CartDB.addToCart(cusId, productId);
                    response.sendRedirect("cart?action=view");
                    break;

                case "remove":
                    long removeId = Long.parseLong(request.getParameter("id"));
                    CartDB.updateQuantity(cusId, removeId, 0);
                    response.sendRedirect("cart?action=view");
                    break;

                case "update":
                    long updateId = Long.parseLong(request.getParameter("id"));
                    int newQuantity = Integer.parseInt(request.getParameter("quantity"));
                    CartDB.updateQuantity(cusId, updateId, newQuantity);
                    response.sendRedirect("cart?action=view");
                    break;

                case "view":
                    Cart myCart = CartDB.getCartByCustomer(cusId);
                    
                    session.setAttribute("cart", myCart);
                    request.getRequestDispatcher("cart.jsp").forward(request, response);
                    break;

                case "checkout":
                    String address = request.getParameter("txtAddress");
                    String phone = request.getParameter("txtPhone");
                    String payMethod = request.getParameter("payMethod");
                    
                    Cart finalCart = CartDB.getCartByCustomer(cusId);
                    if (finalCart.getLineItemList().isEmpty()) {
                        response.sendRedirect("cart?action=view");
                        return;
                    }
                    double totalToPay = 0;
                    for (LineItem item : finalCart.getLineItemList()) {
                        totalToPay += item.getProduct().getSalePrice() * item.getQuantity();
                    }
                    CustomerDB.updateCustomerInfo(cusId, address, phone);
                    account.setCustomerAddress(address);
                    account.setCustomerPhone(phone);
                    session.setAttribute("account", account);

                    if ("banking".equals(payMethod)) {
                        request.setAttribute("totalAmount", totalToPay);
                        request.setAttribute("customerName", account.getCustomerName());
                        request.getRequestDispatcher("payment_qr.jsp").forward(request, response);
                        
                    } else {
                        OrderDB orderDB = new OrderDB();
                        boolean isSuccess = orderDB.insertOrder(cusId, finalCart);
                        if (isSuccess) {
                            CartDB.clearCart(cusId); // Xóa giỏ
                            session.removeAttribute("cart");             
                            request.setAttribute("message", "✅ Đặt hàng thành công! Vui lòng thanh toán bằng tiền mặt khi nhận hàng.");
                            request.getRequestDispatcher("product?action=home").forward(request, response);
                        }
                    }
                    break;
                case "confirmPayment":
                    Cart cartToSave = CartDB.getCartByCustomer(cusId);
                    OrderDB orderDB_QR = new OrderDB();
                    boolean isSuccess_QR = orderDB_QR.insertOrder(cusId, cartToSave);
                    
                    if (isSuccess_QR) {
                        CartDB.clearCart(cusId);
                        session.removeAttribute("cart");             
                        request.setAttribute("message", "🎉 ĐING ĐING! Hệ thống đã ghi nhận thanh toán QR thành công. Cảm ơn bạn!");
                        request.getRequestDispatcher("product?action=home").forward(request, response);
                    }
                    break;

                default:
                    response.sendRedirect("cart?action=view");
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi xử lý giỏ hàng.");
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
