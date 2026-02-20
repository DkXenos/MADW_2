import Foundation
//
//  Week2Lab.swift
//  Lab_Week_1
//
//  Created by Jason TIo on 20/02/26.
//
class Week2Lab{
    public let cafeterias: [Cafeteria]
    public let cart: ShoppingCart
    
    init() {
        self.cart = ShoppingCart()
        self.cafeterias = [
            Cafeteria(name: "Tuku-Tuku", menu: [
                MenuItem(name: "Tahu isi", price: 5000),
                MenuItem(name: "Nasi kuning", price: 20000),
                MenuItem(name: "Nasi campur", price: 15000),
                MenuItem(name: "Air mineral", price: 5000)
            ]),
            Cafeteria(name: "Gotri", menu: [
                MenuItem(name: "Makanan Gotri 1", price: 5000),
                MenuItem(name: "Makanan Gotri 2", price: 10000),
                MenuItem(name: "Makanan Gotri 3", price: 15000),
                MenuItem(name: "Makanan Gotri 4", price: 20000)
            ]),
            Cafeteria(name: "Madam Lie", menu: [
                MenuItem(name: "Makanan Madam Lie 1", price: 5000),
                MenuItem(name: "Makanan Madam Lie 2", price: 10000),
                MenuItem(name: "Makanan Madam Lie 3", price: 15000),
                MenuItem(name: "Makanan Madam Lie 4", price: 20000)
            ]),
            Cafeteria(name: "Kopte", menu: [
                MenuItem(name: "Makanan Kopte 1", price: 5000),
                MenuItem(name: "Makanan Kopte 2", price: 10000),
                MenuItem(name: "Makanan Kopte 3", price: 15000),
                MenuItem(name: "Makanan Kopte 4", price: 20000)
            ])
        ]
    }
    
    func mainMenu(){
        while(true){
            print(" ")
            print("Welcome to UCWALK Cafeteria.")
            print("Please Choose Cafeteria:")
            print(" ")
            print("1. [1] Tuku Tuku")
            print("2. [2] Gotri")
            print("3. [3] Madam Lie")
            print("4. [4] Kopte")
            print("-")
            print("[S] Shopping Cart")
            print("[Q] Quit")
            
            let input = readLine()
            switch input{
            case "1": showStoreMenu(for: cafeterias[0])
            case "2": showStoreMenu(for: cafeterias[1])
            case "3": showStoreMenu(for: cafeterias[2])
            case "4": showStoreMenu(for: cafeterias[3])
            case "s", "S": showCart()
            case "q", "Q": exit(0)
            default: print("Input not valid")
            }
        }
    }
    
    func showStoreMenu(for store: Cafeteria){
        var inStore = true
        while(inStore){
            print("Hi Welcome back to " + store.name)
            print("What would you like to order?")
            
            for(index, item) in store.menu.enumerated() {
                print("[\(index + 1)] \(item.name)")
            }
            print(" ")
            print("[B] Back to Store Menu")
            print("Your Menu Choice?")
            
            let order = readLine()
            
            switch order {
            case "b", "B":
                inStore = false
            case "1", "2", "3", "4":
                let itemIndex = Int(order!)! - 1
                let selectedItem = store.menu[itemIndex]
                
                print("\(selectedItem.name)  \(selectedItem.price)")
                
                print("How many \(selectedItem.name.lowercased()) do you want to buy? ", terminator: "")
                let qtyInput = readLine()
                
                switch Int(qtyInput ?? "0") {
                case let x? where x > 0:
                    
                    cart.addItem(cafeteriaName: store.name, menuItem: selectedItem, quantity: x)
                    
                    print("Thank you for ordering.")
                    
                default:
                    continue
                }
            default:
                continue
            }
        }
    }
    
    public func showCart() {
            var viewingCart = true
            while viewingCart {
                print("--- Shopping Cart ---")
                cart.display()
                
                if cart.isEmpty {
                    print("Press [B] to go back: ", terminator: "")
                    let input = readLine()?.lowercased()
                    if input == "b" { viewingCart = false }
                    continue
                }
                
                print("Press [B] to go back")
                print("Press [P] to pay / checkout")
                print("Press [E] to edit an item's quantity")
                print("Press [R] to remove an item")
                print("Your choice? ", terminator: "")
                
                guard let input = readLine()?.lowercased() else { continue }
                
                switch input {
                case "b":
                    viewingCart = false
                case "p":
                    processPayment()
                    viewingCart = false
                case "e":
                    editCartItem()
                case "r":
                    removeCartItem()
                default:
                    continue
                }
            }
        }
    
    public func editCartItem() {
            print("--- Edit Item Quantity ---")
            for (index, cartItem) in cart.items.enumerated() {
                print("[\(index + 1)] \(cartItem.menuItem.name) (Qty: \(cartItem.quantity))")
            }
            
            print("Enter the number of the item to edit (or [B] to cancel): ", terminator: "")
            guard let input = readLine(), input.lowercased() != "b" else { return }
            
            if let choice = Int(input), choice > 0, choice <= cart.items.count {
                let index = choice - 1
                let selectedItem = cart.items[index]
                
                print("Enter new quantity for \(selectedItem.menuItem.name): ", terminator: "")
                if let qtyInput = readLine(), let newQty = Int(qtyInput) {
                    if newQty > 0 {
                        cart.items[index].quantity = newQty
                        print("Quantity updated successfully.")
                    } else if newQty == 0 {
                        cart.items.remove(at: index)
                        print("\(selectedItem.menuItem.name) removed from cart.")
                    } else {
                        print("Invalid quantity. Must be 0 or higher.")
                    }
                }
            } else {
                print("Invalid item selection.")
            }
        }
        
        public func removeCartItem() {
            print("--- Remove Item ---")
            for (index, cartItem) in cart.items.enumerated() {
                print("[\(index + 1)] \(cartItem.menuItem.name)")
            }
            
            print("Enter the number of the item to remove (or [B] to cancel): ", terminator: "")
            guard let input = readLine(), input.lowercased() != "b" else { return }
            
            if let choice = Int(input), choice > 0, choice <= cart.items.count {
                let index = choice - 1
                let removedItem = cart.items.remove(at: index)
                print("\(removedItem.menuItem.name) has been removed from your cart.")
            } else {
                print("Invalid item selection.")
            }
        }
    
    public func processPayment() {
        let total = cart.totalPrice
        var paying = true
        
        while paying {
            print("Your total order: \(total)")
            print("Enter the amount of your money: ", terminator: "")
            
            guard let input = readLine() else { continue }
            
            
            guard let payment = Int(input) else {
                print("Please enter a valid amount.")
                continue
            }
            
            if payment == 0 {
                print("Payment can't be zero.")
                continue
            }
            
            if payment < 0 {
                print("Please enter a valid amount.")
                continue
            }
            
            if payment >= total {
                let change = payment - total
                print("You pay: \(payment) Change: \(change)")
                print("Enjoy your meals!")
                print("Press [return] to go back to main screen: ", terminator: "")
                _ = readLine()
                cart.clearCart()
                paying = false
            } else {
                print("Please enter a valid amount.")
            }
        }
    }
}


