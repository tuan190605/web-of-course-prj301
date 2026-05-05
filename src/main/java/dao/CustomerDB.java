/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import model.Customer;
import util.ConnectionPool;
/**
 *
 * @author Acer
 */
public class CustomerDB {
    public int insertCustomer(Customer customer) {
        int customerId = 0;
        String sql = "INSERT INTO Customer (customerName, email, customerAddress, customerPhone, note) VALUES (?, ?, ?, ?, ?)";
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            ps.setString(1, customer.getCustomerName());
            ps.setString(2, customer.getEmail());
            ps.setString(3, customer.getCustomerAddress());
            ps.setString(4, customer.getCustomerPhone());
            ps.setString(5, customer.getNote());
            
            ps.executeUpdate(); 
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                customerId = rs.getInt(1); 
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return customerId;
    }
    public static Customer checkLogin(String user, String pass) {
        String sql = "SELECT * FROM Customer WHERE username = ? AND password = ?";
        
        Connection conn = ConnectionPool.getConnection(); 
        
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, pass);
            
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Customer c = new Customer();
                c.setCustomerID(rs.getInt("customerID"));
                c.setCustomerName(rs.getString("customerName"));
                c.setEmail(rs.getString("email"));
                c.setCustomerAddress(rs.getString("customerAddress"));
                c.setCustomerPhone(rs.getString("customerPhone"));
                c.setNote(rs.getString("note"));
                
                c.setUsername(rs.getString("username"));
                c.setPassword(rs.getString("password"));
                c.setRole(rs.getInt("role"));
                
                return c; 
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return null; 
    }
    public static void updateCustomerInfo(int customerID, String newAddress, String newPhone) {
        String sql = "UPDATE Customer SET customerAddress = ?, customerPhone = ? WHERE customerID = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, newAddress);
            ps.setString(2, newPhone);
            ps.setInt(3, customerID);
            ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
    }

    public static boolean checkUsernameExist(String username) {
        String sql = "SELECT * FROM Customer WHERE username = ?";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return true;
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return false;
    }

    public static boolean registerCustomer(Customer c) {
        String sql = "INSERT INTO Customer (customerName, email, customerAddress, customerPhone, username, password, role) VALUES (?, ?, ?, ?, ?, ?, 0)";
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, c.getCustomerName());
            ps.setString(2, c.getEmail());
            ps.setString(3, c.getCustomerAddress());
            ps.setString(4, c.getCustomerPhone());
            ps.setString(5, c.getUsername());
            ps.setString(6, c.getPassword());
            
            int row = ps.executeUpdate();
            return row > 0;
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return false;
    }
}
