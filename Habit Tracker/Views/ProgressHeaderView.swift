//
//  ProgressHeaderView.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import SwiftUI

struct ProgressHeaderView: View {
    let completedCount: Int
    let totalCount: Int

    var progress: Double {
        totalCount > 0 ? Double(completedCount) / Double(totalCount) : 0
    }

    var percentText: String {
        "\(Int((progress * 100).rounded()))%"
    }

    var statusText: String {
        if completedCount == 0 {
            return "Nothing done yet. Slide a habit to start!"
        } else if completedCount == totalCount {
            return "Every habit is done for today."
        } else {
            return "\(totalCount - completedCount) left. Keep going!"
        }
    }

    var body: some View {
        HStack(spacing: 18) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Daily Habits")
                    .font(.system(size: 34, weight: .black))
                    .foregroundStyle(Color(red: 0.18, green: 0.18, blue: 0.23))

                Text("\(completedCount) of \(totalCount) completed")
                    .font(.system(size: 17, weight: .bold))
                    .foregroundStyle(Color(red: 0.44, green: 0.42, blue: 0.49))

                Text(statusText)
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(Color.gray)
            }

            Spacer()

            ProgressRingView(progress: progress, label: percentText)
        }
    }
}

struct ProgressRingView: View {
    let progress: Double
    let label: String

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color(red: 0.92, green: 0.92, blue: 0.95), lineWidth: 10)

            // Ring fills clockwise from the top as habits are completed.
            Circle()
                .trim(from: 0, to: progress)
                .stroke(Color.green, style: StrokeStyle(lineWidth: 10, lineCap: .round))
                .rotationEffect(.degrees(-90))

            Text(label)
                .font(.system(size: 18, weight: .black))
                .foregroundStyle(Color(red: 0.18, green: 0.18, blue: 0.23))
                .contentTransition(.numericText())
        }
        .frame(width: 84, height: 84)
        .animation(.easeInOut(duration: 0.6), value: progress)
    }
}

#Preview {
    ProgressHeaderView(completedCount: 2, totalCount: 6)
        .padding()
}
