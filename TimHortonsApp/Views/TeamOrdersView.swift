//
//  TeamOrdersView.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Shows all team orders in a scrollable List.
//  Swipe left on any row to delete an order.
//
//  Concepts used: List, ForEach, .onDelete, @EnvironmentObject, NavigationStack
//

import SwiftUI

struct TeamOrdersView: View {

    // Access the shared order list from the environment
    @EnvironmentObject var store: OrderStore

    var body: some View {
        NavigationStack {
            Group {

                // Show a friendly message if no orders have been added yet
                if store.orders.isEmpty {
                    VStack(spacing: 20) {
                        Image(systemName: "cup.and.saucer")
                            .font(.system(size: 64))
                            .foregroundColor(.gray)

                        Text("No orders yet!")
                            .font(.title2).bold()

                        Text("Tap \"Add Order\" below to get started.")
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding()

                } else {

                    // List of all orders — shows name, drink+size, and optional notes
                    List {
                        ForEach(store.orders) { order in
                            VStack(alignment: .leading, spacing: 4) {

                                // Person's name as the headline
                                Text(order.name)
                                    .font(.headline)

                                // Size + drink on one line
                                Text("\(order.size)  \(order.drink)")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)

                                // Only show notes row if the person added extras
                                if !order.notes.isEmpty {
                                    Text("Notes: \(order.notes)")
                                        .font(.caption)
                                        .foregroundColor(.gray)
                                }
                            }
                            .padding(.vertical, 4)
                        }
                        // Swipe left on any row to delete it
                        .onDelete(perform: store.deleteOrder)
                    }
                }
            }
            .navigationTitle("☕ Team Orders")
            .toolbar {
                // EditButton lets users tap to enter delete mode (alternative to swipe)
                EditButton()
            }
        }
    }
}

#Preview {
    TeamOrdersView()
        .environmentObject(OrderStore())
}
