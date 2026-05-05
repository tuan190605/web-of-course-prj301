/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;
import java.util.ArrayList;
import java.util.List;
/**
 *
 * @author Acer
 */
public class Cart {
    private List<LineItem> lineItemList;
    
    public Cart() {
        lineItemList = new ArrayList<>();
    }

    public List<LineItem> getLineItemList() {
        return lineItemList;
    }
    
    public void addItem(LineItem item) {
        long code = item.getProduct().getProductID();
        int quantity = item.getQuantity();
        
        for (LineItem lineItem : lineItemList) {
            if (lineItem.getProduct().getProductID() == code) {
                lineItem.setQuantity(lineItem.getQuantity() + quantity);
                return;
            }
        }
        lineItemList.add(item);
    }
    
    public void removeItem(long productID) {
        for (int i = 0; i < lineItemList.size(); i++) {
            LineItem lineItem = lineItemList.get(i);
            if (lineItem.getProduct().getProductID() == productID) {
                lineItemList.remove(i);
                return;
            }
        }
    }
    
    public double getTotalAmount() {
        double total = 0;
        for (LineItem item : lineItemList) {
            total += item.getTotal();
        }
        return total;
    }
}
