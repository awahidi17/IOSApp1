//
//  TimHortonsAppApp.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Entry point for the Tim Hortons Team Order app.
//  Creates one shared OrderStore and passes it to all views
//  using .environmentObject so every screen can access it.
//

import SwiftUI

@main
struct TimHortonsAppApp: App {

    // @StateObject creates the store once and keeps it alive the whole time the app is open
    @StateObject var store = OrderStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store) // makes store available to all child views
        }
    }
}
