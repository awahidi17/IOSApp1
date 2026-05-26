//
//  AddOrderView.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Form where a team member picks their Tim Hortons order.
//  Includes a "Load Last Order" button so returning members
//  can re-use yesterday's order in one tap.
//
//  Concepts used: Form, @State, @EnvironmentObject, @AppStorage,
//                 Picker, TextField, Button, .alert
//

import SwiftUI

struct AddOrderView: View {

    // Shared store — gives us access to addOrder() and lastOrder()
    @EnvironmentObject var store: OrderStore

    // @State holds each form field locally until the Save button is tapped
    @State private var name  = ""
    @State private var drink = "Original Blend Coffee"
    @State private var size  = "Medium"
    @State private var notes = ""

    // @AppStorage saves the last-used name to UserDefaults automatically
    // so the name field is pre-filled next time the app opens
    @AppStorage("lastUsedName") private var lastUsedName = ""

    // Controls whether the "Order Saved" confirmation alert is showing
    @State private var showConfirmation = false

    // Tim Hortons drink options shown in the Picker
    let drinks = [
        "Original Blend Coffee",
        "Dark Roast Coffee",
        "French Vanilla",
        "Latte",
        "Cappuccino",
        "Iced Capp",
        "Steeped Tea",
        "Green Tea",
        "Hot Chocolate"
    ]

    // Size options
    let sizes = ["Small", "Medium", "Large", "Extra Large"]

    var body: some View {
        Form {

            // ── Person Section ──────────────────────────────────────
            Section(header: Text("Person")) {

                TextField("Your name", text: $name)
                    .autocorrectionDisabled()
                    .onAppear {
                        // Pre-fill name from last session if available
                        if name.isEmpty { name = lastUsedName }
                    }

                // Only show "Load Last Order" if we have a saved order for this name
                if !name.isEmpty, store.lastOrder(for: name) != nil {
                    Button("↩︎  Load \(name)'s Last Order") {
                        loadLastOrder()
                    }
                    .foregroundColor(.red)
                }
            }

            // ── Drink Section ────────────────────────────────────────
            Section(header: Text("Drink")) {

                // Picker scrolls through the drinks list
                Picker("Drink", selection: $drink) {
                    ForEach(drinks, id: \.self) { Text($0) }
                }

                // Segmented picker for size — easy to tap on mobile
                Picker("Size", selection: $size) {
                    ForEach(sizes, id: \.self) { Text($0) }
                }
                .pickerStyle(.segmented)
            }

            // ── Extras / Notes Section ───────────────────────────────
            Section(header: Text("Extras / Notes"),
                    footer: Text("e.g. double double, oat milk, extra hot")) {
                TextField("Optional extras", text: $notes)
            }

            // ── Save Button ──────────────────────────────────────────
            Section {
                Button("Save Order") {
                    saveOrder()
                }
                .frame(maxWidth: .infinity, alignment: .center)
                .foregroundColor(.white)
                .listRowBackground(Color.red)
                // Disable the button until both name and drink are filled in
                .disabled(name.trimmingCharacters(in: .whitespaces).isEmpty)
            }
        }
        // Confirmation pop-up shown after a successful save
        .alert("Order Saved! ✅", isPresented: $showConfirmation) {
            Button("OK", role: .cancel) { }
        } message: {
            Text("\(name)'s \(size) \(drink) has been added to the team order.")
        }
    }

    // MARK: - Helper Functions

    // Builds an Order object and adds it to the shared store
    private func saveOrder() {
        let newOrder = Order(
            name:  name.trimmingCharacters(in: .whitespaces),
            drink: drink,
            size:  size,
            notes: notes
        )
        store.addOrder(order: newOrder)
        lastUsedName = name   // remember name for next time via @AppStorage

        // Reset the form (keep name for convenience if adding multiple orders)
        drink = "Original Blend Coffee"
        size  = "Medium"
        notes = ""
        showConfirmation = true
    }

    // Fills the form fields with the person's most recent saved order
    private func loadLastOrder() {
        guard let last = store.lastOrder(for: name) else { return }
        drink = last.drink
        size  = last.size
        notes = last.notes
    }
}

#Preview {
    NavigationStack {
        AddOrderView()
            .navigationTitle("Add Order")
    }
    .environmentObject(OrderStore())
}
