/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import util.ConnectionPool;
/**
 *
 * @author Acer
 */
public class ProductDB {
    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product ORDER BY price ASC"; 
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Product p = new Product(
                    rs.getLong("productID"),
                    rs.getString("productName"),
                    rs.getString("description"),
                    rs.getInt("categoryID"),
                    rs.getDouble("price"),
                    rs.getString("image_url")  
                );
                p.setDiscount(rs.getInt("discount"));
                list.add(p);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return list;
    }
    
    public List<Product> searchProducts(String keyword) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE productName LIKE ? OR description LIKE ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product(rs.getLong("productID"), rs.getString("productName"), rs.getString("description"), rs.getInt("categoryID"), rs.getDouble("price"), rs.getString("image_url"));
                
                p.setDiscount(rs.getInt("discount")); 
                
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }

    public List<Product> getProductsByCategory(int categoryId) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE categoryID = ? ORDER BY price ASC";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Product p = new Product(rs.getLong("productID"), rs.getString("productName"), rs.getString("description"), rs.getInt("categoryID"), rs.getDouble("price"), rs.getString("image_url"));
                
                p.setDiscount(rs.getInt("discount")); 
                
                list.add(p);
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }
    
    public Product getProductById(long id) {
        Product p = null;
        String sql = "SELECT * FROM Product WHERE productID = ?";
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            
            if (rs.next()) {
                p = new Product(
                    rs.getLong("productID"),
                    rs.getString("productName"),
                    rs.getString("description"),
                    rs.getInt("categoryID"),
                    rs.getDouble("price"),
                    rs.getString("image_url")
                );
                p.setDiscount(rs.getInt("discount"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return p;
    }
    public boolean insertProduct(Product p) {
        boolean success = false;
        String sql = "INSERT INTO Product (productName, description, categoryID, price, image_url) VALUES (?, ?, ?, ?, ?)";
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, p.getProductName());
            ps.setString(2, p.getDescription());
            ps.setInt(3, p.getCategoryID());
            ps.setDouble(4, p.getPrice());
            ps.setString(5, p.getImageUrl());
            
            int rowsAffected = ps.executeUpdate();
            if (rowsAffected > 0) {
                success = true; 
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return success;
    }
    public int getTotalProducts() {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM Product";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                total = rs.getInt(1);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return total;
    }


    public List<Product> getProductsByPage(int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product ORDER BY price ASC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, (pageIndex - 1) * pageSize); 
            ps.setInt(2, pageSize); 
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getLong("productID"), rs.getString("productName"), rs.getString("description"), rs.getInt("categoryID"), rs.getDouble("price"), rs.getString("image_url")));
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }
    public int getTotalSearchProducts(String keyword) {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM Product WHERE productName LIKE ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return total;
    }

    public List<Product> searchProductsByPage(String keyword, int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE productName LIKE ? ORDER BY price ASC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, "%" + keyword + "%");
            ps.setInt(2, (pageIndex - 1) * pageSize);
            ps.setInt(3, pageSize);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getLong("productID"), rs.getString("productName"), rs.getString("description"), rs.getInt("categoryID"), rs.getDouble("price"), rs.getString("image_url")));
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }

    public int getTotalProductsByCategory(int categoryId) {
        int total = 0;
        String sql = "SELECT COUNT(*) FROM Product WHERE categoryID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) total = rs.getInt(1);
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return total;
    }

    public List<Product> getProductsByCategoryByPage(int categoryId, int pageIndex, int pageSize) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE categoryID = ? ORDER BY price ASC OFFSET ? ROWS FETCH NEXT ? ROWS ONLY";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, categoryId);
            ps.setInt(2, (pageIndex - 1) * pageSize);
            ps.setInt(3, pageSize);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(new Product(rs.getLong("productID"), rs.getString("productName"), rs.getString("description"), rs.getInt("categoryID"), rs.getDouble("price"), rs.getString("image_url")));
            }
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
        return list;
    }
    public static void updateDiscount(long productID, int discount) {
        String sql = "UPDATE Product SET discount = ? WHERE productID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setInt(1, discount);
            ps.setLong(2, productID);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); } 
        finally { ConnectionPool.freeConnection(conn); }
    }

    public void deleteProduct(long id) {
        String sql = "DELETE FROM Product WHERE productID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setLong(1, id);
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        finally { ConnectionPool.freeConnection(conn); }
    }

    public void updateProduct(Product p) {
        String sql = "UPDATE Product SET productName=?, description=?, categoryID=?, price=?, image_url=? WHERE productID=?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, p.getProductName());
            ps.setString(2, p.getDescription());
            ps.setInt(3, p.getCategoryID());
            ps.setDouble(4, p.getPrice());
            ps.setString(5, p.getImageUrl());
            ps.setLong(6, p.getProductID());
            ps.executeUpdate();
        } catch (Exception e) { e.printStackTrace(); }
        finally { ConnectionPool.freeConnection(conn); }
    }
}
