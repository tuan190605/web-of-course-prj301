/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import model.Cart;
import model.LineItem;
import model.Product;
import util.ConnectionPool;
/**
 *
 * @author Acer
 */
public class CartDB {
    public static Cart getCartByCustomer(int customerID) {
        Cart cart = new Cart();
        String sql = "SELECT * FROM CartItem WHERE customerID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, customerID);
            ResultSet rs = ps.executeQuery();
            
            ProductDB pdb = new ProductDB();
            while (rs.next()) {
                long productID = rs.getLong("productID");
                int quantity = rs.getInt("quantity");
                
                Product p = pdb.getProductById(productID);
                if (p != null) {
                    cart.addItem(new LineItem(p, quantity));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return cart;
    }

    public static void addToCart(int customerID, long productID) {
        String checkSql = "SELECT quantity FROM CartItem WHERE customerID = ? AND productID = ?";
        String updateSql = "UPDATE CartItem SET quantity = quantity + 1 WHERE customerID = ? AND productID = ?";
        String insertSql = "INSERT INTO CartItem (customerID, productID, quantity) VALUES (?, ?, 1)";
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement psCheck = conn.prepareStatement(checkSql);
            psCheck.setInt(1, customerID);
            psCheck.setLong(2, productID);
            ResultSet rs = psCheck.executeQuery();
            
            if (rs.next()) {
                PreparedStatement psUpdate = conn.prepareStatement(updateSql);
                psUpdate.setInt(1, customerID);
                psUpdate.setLong(2, productID);
                psUpdate.executeUpdate();
            } else {
                PreparedStatement psInsert = conn.prepareStatement(insertSql);
                psInsert.setInt(1, customerID);
                psInsert.setLong(2, productID);
                psInsert.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
    }

    public static void updateQuantity(int customerID, long productID, int newQuantity) {
        Connection conn = ConnectionPool.getConnection();
        try {
            if (newQuantity <= 0) {
                String deleteSql = "DELETE FROM CartItem WHERE customerID = ? AND productID = ?";
                PreparedStatement psDel = conn.prepareStatement(deleteSql);
                psDel.setInt(1, customerID);
                psDel.setLong(2, productID);
                psDel.executeUpdate();
            } else {
                String updateSql = "UPDATE CartItem SET quantity = ? WHERE customerID = ? AND productID = ?";
                PreparedStatement psUp = conn.prepareStatement(updateSql);
                psUp.setInt(1, newQuantity);
                psUp.setInt(2, customerID);
                psUp.setLong(3, productID);
                psUp.executeUpdate();
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
    }

    public static void clearCart(int customerID) {
        String sql = "DELETE FROM CartItem WHERE customerID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, customerID);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
    }
}
