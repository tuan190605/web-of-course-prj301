/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.Cart;
import model.LineItem;
import model.Order;
import util.ConnectionPool;
/**
 *
 * @author Acer
 */
public class OrderDB {
    public boolean insertOrder(int customerId, Cart cart) {
        boolean result = false;
        Connection conn = null;
        
        try {
            conn = ConnectionPool.getConnection();
            conn.setAutoCommit(false); 

            String sqlOrder = "INSERT INTO Orders (customerID, totalAmount) VALUES (?, ?)";
            PreparedStatement psOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            psOrder.setInt(1, customerId);
            psOrder.setDouble(2, cart.getTotalAmount());
            psOrder.executeUpdate();
            
            int orderId = 0;
            ResultSet rsOrder = psOrder.getGeneratedKeys();
            if (rsOrder.next()) {
                orderId = rsOrder.getInt(1);
            }

            String sqlLineItem = "INSERT INTO LineItem (orderID, productID, quantity, price) VALUES (?, ?, ?, ?)";
            PreparedStatement psLineItem = conn.prepareStatement(sqlLineItem);
            
            for (LineItem item : cart.getLineItemList()) {
                psLineItem.setInt(1, orderId);
                psLineItem.setLong(2, item.getProduct().getProductID());
                psLineItem.setInt(3, item.getQuantity());
                psLineItem.setDouble(4, item.getProduct().getPrice());
                
                psLineItem.executeUpdate(); 
            }

            conn.commit();
            result = true;
            System.out.println("Lưu đơn hàng thành công!");

        } catch (Exception e) {
            try {
                if (conn != null) {
                    conn.rollback();
                    System.out.println("Có lỗi! Đã hoàn tác đơn hàng.");
                }
            } catch (Exception ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
        } finally {
            try {
                if (conn != null) conn.setAutoCommit(true);
            } catch (Exception e) {}
            ConnectionPool.freeConnection(conn);
        }
        
        return result;
    }
    public static List<Order> getOrdersByCustomer(int customerID) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE customerID = ? ORDER BY orderDate DESC";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, customerID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("orderID"));
                o.setOrderDate(rs.getDate("orderDate"));
                o.setTotalAmount(rs.getDouble("totalAmount"));
                o.setStatus(rs.getInt("status"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }

    public static List<Order> getAllOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT o.*, c.customerName FROM Orders o JOIN Customer c ON o.customerID = c.customerID ORDER BY o.orderDate DESC";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("orderID"));
                o.setOrderDate(rs.getDate("orderDate"));
                o.setTotalAmount(rs.getDouble("totalAmount"));
                o.setStatus(rs.getInt("status"));
                o.setCustomerName(rs.getString("customerName")); 
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }

    public static void updateOrderStatus(int orderID, int status) {
        String sql = "UPDATE Orders SET status = ? WHERE orderID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, status);
            ps.setInt(2, orderID);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
    }
    public static List<Order> getRecentOrders() {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT TOP 5 o.orderID, c.customerName, o.totalAmount " +
                     "FROM Orders o JOIN Customer c ON o.customerID = c.customerID " +
                     "ORDER BY o.orderDate DESC";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Order o = new Order();
                o.setOrderID(rs.getInt("orderID"));
                o.setCustomerName(rs.getString("customerName"));
                o.setTotalAmount(rs.getDouble("totalAmount"));
                list.add(o);
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }
}
