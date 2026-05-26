//
//  ContentView.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Root view of the app. Uses a TabView to switch between the
//  three main screens — same pattern as the HIITFit tutorial.
//

import SwiftUI

struct ContentView: View {

    // Pull the shared store from the environment (set up in TimHortonsAppApp.swift)
    @EnvironmentObject var store: OrderStore

    var body: some View {
        TabView {

            // Tab 1 — View all team orders
            TeamOrdersView()
                .tabItem {
                    Label("Team Orders", systemImage: "person.3.fill")
                }

            // Tab 2 — Add a new order
            NavigationStack {
                AddOrderView()
                    .navigationTitle("Add Order")
            }
            .tabItem {
                Label("Add Order", systemImage: "plus.circle.fill")
            }

            // Tab 3 — Coffee run countdown timer
            NavigationStack {
                TimerView()
                    .navigationTitle("Coffee Run Timer")
            }
            .tabItem {
                Label("Timer", systemImage: "timer")
            }
        }
        .tint(.red) // Tim Hortons red accent colour on tabs and buttons
    }
}

#Preview {
    ContentView()
        .environmentObject(OrderStore())
}
