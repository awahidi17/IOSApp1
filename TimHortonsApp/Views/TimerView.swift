//
//  TimerView.swift
//  TimHortonsApp
//  Created by Ahmad Wahidi on 2026-05-25.
//
//  Countdown timer for the coffee run.
//  Set how many minutes the run will take, press Start,
//  and the ring shrinks as time runs out.
//
//  Concepts used: Timer.publish, @State, .onReceive, animation, Slider
//

import SwiftUI
import Combine

struct TimerView: View {

    // Total duration the user picked (in seconds) — default 10 minutes
    @State private var duration: Double = 600

    // Seconds left on the countdown
    @State private var timeRemaining: Double = 600

    // Whether the timer is actively ticking
    @State private var running = false

    // Timer fires every 1 second on the main thread — same pattern as HIITFit
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()

    var body: some View {
        VStack(spacing: 32) {

            Text("Set a deadline for the coffee run")
                .font(.subheadline)
                .foregroundColor(.secondary)

            // ── Circular Countdown Ring ──────────────────────────────
            ZStack {
                // Grey background ring
                Circle()
                    .stroke(Color.gray.opacity(0.2), lineWidth: 16)

                // Red foreground ring that shrinks as time runs out
                Circle()
                    .trim(from: 0, to: CGFloat(timeRemaining / max(duration, 1)))
                    .stroke(
                        Color.red,
                        style: StrokeStyle(lineWidth: 16, lineCap: .round)
                    )
                    .rotationEffect(.degrees(-90)) // start at the top
                    .animation(.linear(duration: 1), value: timeRemaining)

                // Time remaining shown in the centre
                Text(timeString(from: timeRemaining))
                    .font(.system(size: 52, weight: .bold, design: .monospaced))
            }
            .frame(width: 220, height: 220)

            // ── Duration Slider (hidden while timer is running) ──────
            if !running {
                VStack(spacing: 6) {
                    Text("Duration: \(Int(duration / 60)) min")
                        .font(.subheadline)

                    // Drag slider to set 1–30 minutes
                    Slider(value: $duration, in: 60...1800, step: 60)
                        .tint(.red)
                        .onChange(of: duration) { _, newValue in
                            timeRemaining = newValue // reset clock when duration changes
                        }
                }
                .padding(.horizontal, 32)
            }

            // ── Control Buttons ──────────────────────────────────────
            HStack(spacing: 20) {

                // Start / Pause button
                Button(running ? "Pause" : "Start") {
                    running.toggle()
                }
                .buttonStyle(.borderedProminent)
                .tint(.red)

                // Reset button — brings timer back to the chosen duration
                Button("Reset") {
                    running       = false
                    timeRemaining = duration
                }
                .buttonStyle(.bordered)
            }
            .font(.title3)

            // ── Done Banner ──────────────────────────────────────────
            if timeRemaining == 0 {
                Text("☕ Run complete — go pick up your order!")
                    .font(.headline)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
                    .padding()
            }
        }
        .padding()
        // onReceive fires every second from the Timer publisher
        .onReceive(timer) { _ in
            guard running, timeRemaining > 0 else { return }
            timeRemaining -= 1
            if timeRemaining == 0 { running = false }
        }
    }

    // MARK: - Helper

    // Converts a number of seconds into a "mm:ss" string (e.g. "09:45")
    private func timeString(from seconds: Double) -> String {
        let m = Int(seconds) / 60
        let s = Int(seconds) % 60
        return String(format: "%02d:%02d", m, s)
    }
}

#Preview {
    TimerView()
}
