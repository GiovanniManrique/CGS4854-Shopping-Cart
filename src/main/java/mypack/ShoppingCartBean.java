/*
 *   Author     : Group 6 CGS4854
 *   
 *   Authors:              FIU ID    
 *   Edward Shaffer        6451221
 *   Courtney Lake         5161306   
 *   Giovanni Manrique     6527444
 *   Kayla Rojas           6336638
 *
 *   Project 1
 * ------------------------------------------------------------
*/

package mypack;

import java.util.ArrayList;
import java.util.List;

public class ShoppingCartBean {

    private List<CartItemBean> items = new ArrayList<>();

    public void addItem(CartItemBean item) {

        boolean exists = false;

        for (CartItemBean existingItem : items) {
            if (existingItem.getProductId() == item.getProductId()) {
                existingItem.setProductQuantity(
                    existingItem.getProductQuantity() + item.getProductQuantity()
                );
                exists = true;
                break;
            }
        }

        if (!exists) {
            items.add(item);
        }
    }

    public boolean removeItem(int productId) {
        return items.removeIf(item -> item.getProductId() == productId);
    }

    public List<CartItemBean> getItems() {
        return items;
    }
}