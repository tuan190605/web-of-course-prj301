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
import model.Category;
import util.ConnectionPool;

/**
 *
 * @author Acer
 */
public class CategoryDB {
        public List<Category> getAllCategories() {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM Category";
        
        Connection conn = ConnectionPool.getConnection();
        try {
            PreparedStatement ps = conn.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            while (rs.next()) {
                Category cat = new Category(
                    rs.getInt("categoryID"),
                    rs.getString("categoryName"),
                    rs.getString("iconUrl")
                );
                list.add(cat);
            }
        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            ConnectionPool.freeConnection(conn);
        }
        return list;
    }
}
