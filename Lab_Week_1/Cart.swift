import Foundation
//
//  Cart.swift
//  Lab_Week_1
//
//  Created by Jason TIo on 20/02/26.
//

class ShoppingCart {
    public var items: [CartItem] = []
    
    var isEmpty: Bool {
        return items.isEmpty
    }
    
    var totalPrice: Int {
        return items.reduce(0) { $0 + ($1.menuItem.price * $1.quantity) }
    }
    
    func addItem(cafeteriaName: String, menuItem: MenuItem, quantity: Int) {
        if let existingItem = items.first(where: { $0.menuItem.name == menuItem.name && $0.cafeteriaName == cafeteriaName }) {
            existingItem.quantity += quantity
        } else {
            items.append(CartItem(cafeteriaName: cafeteriaName, menuItem: menuItem, quantity: quantity))
        }
    }
    
    func clearCart() {
        items.removeAll()
    }
    
    func display() {
        if isEmpty {
            print("Your cart is empty.")
            return
        }
        
        let groupedItems = Dictionary(grouping: items, by: { $0.cafeteriaName })
        
        for (cafeteria, cartItems) in groupedItems {
            print("Your order from \(cafeteria):")
            for cartItem in cartItems {
                print("- \(cartItem.menuItem.name) x\(cartItem.quantity)")
            }
        }
    }
}
