//
//  HabitScreen.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import SwiftUI

struct HabitScreen: View {
    @State var habits = sampleHabits
    @State var isShowingAddHabit = false

    var completedCount: Int {
        habits.filter { $0.isCompleted }.count
    }

    var isAllDone: Bool {
        completedCount == habits.count
    }

    var body: some View {
        ZStack {
            Color(red: 0.97, green: 0.97, blue: 0.98)
                .ignoresSafeArea()

            VStack(spacing: 16) {
                ProgressHeaderView(
                    completedCount: completedCount,
                    totalCount: habits.count
                )

                ScrollView {
                    habitList
                }

                HStack(spacing: 12) {
                    Button {
                        startNewDay()
                    } label: {
                        Text("Start New Day")
                            .font(.system(size: 20, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                            .background(Color.blue)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }

                    Button {
                        isShowingAddHabit = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.system(size: 22, weight: .black))
                            .foregroundStyle(.white)
                            .frame(width: 56, height: 56)
                            .background(Color.green)
                            .clipShape(RoundedRectangle(cornerRadius: 18))
                    }
                    .accessibilityLabel("Add Habit")
                }
            }
            .padding(18)
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.7), value: isAllDone)
        .sheet(isPresented: $isShowingAddHabit) {
            AddHabitView(onAdd: addHabit)
        }
    }

    var habitList: some View {
        VStack(spacing: 14) {
            if isAllDone {
                CompletionPanelView(onStartNewDay: startNewDay)
                    .transition(.scale.combined(with: .opacity))
            }

            ForEach(habits) { habit in
                HabitRow(
                    habit: habit,
                    onComplete: { completeHabit(habit) }
                )
            }
        }
        .padding(.vertical, 6)
        .padding(.horizontal, 2)
    }

    func completeHabit(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else {
            return
        }

        habits[index].isCompleted = true
    }

    func addHabit(title: String, icon: String) {
        // Give the new habit an id one higher than any existing habit.
        let nextId = (habits.map { $0.id }.max() ?? 0) + 1

        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            habits.append(Habit(id: nextId, title: title, icon: icon))
        }
    }

    func startNewDay() {
        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
            for index in habits.indices {
                habits[index].isCompleted = false
            }
        }
    }
}

struct CompletionPanelView: View {
    let onStartNewDay: () -> Void

    var body: some View {
        VStack(spacing: 12) {
            Text("All done today 🎉")
                .font(.system(size: 28, weight: .black))
                .foregroundStyle(Color(red: 0.18, green: 0.18, blue: 0.23))

            Text("Nice work! You completed every habit!")
                .font(.system(size: 16, weight: .bold))
                .foregroundStyle(Color.gray)
                .multilineTextAlignment(.center)

            Button {
                onStartNewDay()
            } label: {
                Text("Start New Day")
                    .font(.system(size: 18, weight: .bold))
                    .padding(.horizontal, 20)
                    .padding(.vertical, 10)
            }
            .buttonStyle(.bordered)
            .tint(.green)
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 24)
                .fill(Color.green.opacity(0.15))
        )
    }
}

#Preview {
    HabitScreen()
}
