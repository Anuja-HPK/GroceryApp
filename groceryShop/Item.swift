//
//  Item.swift
//  groceryShop
//
//  Created by Anuja Hapukotuwa on 2025-10-23.
//
import SwiftUI
import Foundation
import Combine

struct Item: Identifiable, Equatable {
    let id: UUID
    var name: String
    var price: Double
    var image: String
    var count: Int = 0
    
    init(id: UUID = UUID(), name: String, price: Double, image: String) {
        self.id = id
        self.name = name
        self.price = price
        self.image = image
    }
}

class ItemViewModel: ObservableObject {
    @Published var items: [Item] = [
        Item(name: "Broccoli", price: 10.0, image: "🥦"),
        Item(name: "Banana", price: 10.0, image: "🍌"),
        Item(name: "Avocado", price: 10.0, image: "🥑"),
        Item(name: "Chicken", price: 10.0, image: "🍗"),
        Item(name: "Water", price: 10.0, image: "💧")
    ]
    
    func increaseCount(for item: Item) {
        if let index = items.firstIndex(where: { $0.id == item.id }) {
            items[index].count += 1
        }
    }
    
    func decreaseCount(for item: Item) {
        if let index = items.firstIndex(where: { $0.id == item.id }),
           items[index].count > 0 {
            items[index].count -= 1
        }
    }
}
