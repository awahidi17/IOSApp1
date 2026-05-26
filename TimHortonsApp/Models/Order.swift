//
//  Order.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Data model for one team member's coffee order.
//  Identifiable: gives each order a unique ID so SwiftUI can track it in a List.
//  Codable: lets us save and load orders from UserDefaults (persistence).
//

import Foundation

struct Order: Identifiable, Codable {
    var id   = UUID()      // unique ID auto-generated for each order
    var name: String       // team member's name
    var drink: String      // drink choice (e.g. "Original Blend Coffee")
    var size: String       // size choice (e.g. "Medium")
    var notes: String      // any extras (e.g. "double double, oat milk")
}
