//
//  OrderStore.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  The central "brain" of the app. Holds all team orders and
//  saves them to UserDefaults so orders survive app restarts.
//
//  ObservableObject: tells SwiftUI to refresh views when data changes.
//  @Published: any change to 'orders' automatically updates the UI.
//

import Foundation
import SwiftUI
import Combine

class OrderStore: ObservableObject {

    // @Published means any view watching this will refresh when orders changes
    @Published var orders: [Order] = [] {
        didSet { save() } // auto-save every time the list changes
    }

    // The key used to store orders in UserDefaults
    private let saveKey = "SavedOrders"

    // Called once when the app launches — loads any previously saved orders
    init() {
        load()
    }

    // MARK: - Order Actions

    // Adds a new order to the list
    func addOrder(order: Order) {
        orders.append(order)
    }

    // Deletes orders at the given positions (used by swipe-to-delete in a List)
    func deleteOrder(at offsets: IndexSet) {
        orders.remove(atOffsets: offsets)
    }

    // Finds the most recent saved order for a given person's name
    // Used by the "Load Last Order" button in AddOrderView
    func lastOrder(for name: String) -> Order? {
        orders.last { $0.name.lowercased() == name.lowercased() }
    }

    // MARK: - Persistence (UserDefaults)

    // Converts orders to JSON data and saves it
    private func save() {
        if let encoded = try? JSONEncoder().encode(orders) {
            UserDefaults.standard.set(encoded, forKey: saveKey)
        }
    }

    // Reads saved JSON data and converts it back to an array of Orders
    private func load() {
        if let data    = UserDefaults.standard.data(forKey: saveKey),
           let decoded = try? JSONDecoder().decode([Order].self, from: data) {
            orders = decoded
        }
    }
}
