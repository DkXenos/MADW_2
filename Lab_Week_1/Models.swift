import Foundation
//
//  Models.swift
//  Lab_Week_1
//
//  Created by Jason TIo on 20/02/26.
//
struct MenuItem{
    let name: String
    let price: Int
}

struct Cafeteria {
    let name: String
    let menu: [MenuItem]
}

class CartItem {
    let cafeteriaName: String 
    let menuItem: MenuItem
    var quantity: Int
    
    init(cafeteriaName: String, menuItem: MenuItem, quantity: Int) {
        self.cafeteriaName = cafeteriaName
        self.menuItem = menuItem
        self.quantity = quantity
    }
    
    
}


