//
//  HabitRow.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import SwiftUI

struct HabitRow: View {
    let habit: Habit
    let onComplete: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 12) {
                Image(systemName: habit.icon)
                    .font(.system(size: 20, weight: .bold))
                    .foregroundStyle(habit.isCompleted ? Color.green : Color(red: 0.18, green: 0.18, blue: 0.23))
                    .frame(width: 28)

                Text(habit.title)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(habit.isCompleted ? Color.gray : Color(red: 0.18, green: 0.18, blue: 0.23))
                    .strikethrough(habit.isCompleted, color: .gray)

                Spacer()

                if habit.isCompleted {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 30, weight: .bold))
                        .foregroundStyle(Color.green)
                        .transition(.scale(scale: 0.1).combined(with: .opacity))
                }
            }

            // The slide track collapses away once the habit is completed.
            if !habit.isCompleted {
                SlideToConfirmView(
                    label: "Slide to complete",
                    onConfirm: onComplete
                )
                .transition(.scale(scale: 0.9, anchor: .top).combined(with: .opacity))
            }
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(habit.isCompleted ? Color.green.opacity(0.12) : .white)
                .shadow(color: .black.opacity(0.12), radius: 5, x: 0, y: 2)
        )
        .animation(.spring(response: 0.4, dampingFraction: 0.6), value: habit.isCompleted)
    }
}

#Preview {
    VStack(spacing: 16) {
        HabitRow(habit: Habit(id: 1, title: "Read for 20 minutes", icon: "book.fill"), onComplete: {})
        HabitRow(habit: Habit(id: 2, title: "Go for a walk", icon: "figure.walk", isCompleted: true), onComplete: {})
    }
    .padding()
}
