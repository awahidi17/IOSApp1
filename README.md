# iOSApp1 ☕ Tim Hortons Team Order App

A SwiftUI iOS app built for MWD3A – iOS Development (Assignment 1).

## What It Does
Instead of writing down coffee orders on paper, team members can use this app to record each person's Tim Hortons order and save it for future use.

## Features
- 📋 Add Order — Pick your drink, size, and extras from a Tim Hortons menu
- 👥 Team Orders — See all team members' orders in one list, swipe to delete
- ⏱ Coffee Run Timer — Countdown timer so everyone knows when to expect their order
- 💾 Saves orders between sessions so returning members can reload their last order in one tap

## Tech Stack
- Swift & SwiftUI
- @State, @AppStorage, @EnvironmentObject
- ObservableObject + @Published
- UserDefaults for persistence
- Timer.publish() for the countdown
- TabView, NavigationStack, Form, List

## How to Run
1. Clone the repo
2. Open TimHortonsApp.xcodeproj in Xcode
3. Select an iPhone simulator
4. Press ⌘R to build and run
