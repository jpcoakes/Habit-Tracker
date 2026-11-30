//
//  AddHabitView.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import SwiftUI

struct AddHabitView: View {
    let onAdd: (String, String) -> Void

    @Environment(\.dismiss) var dismiss

    @State var title = ""
    @State var selectedIcon = "star.fill"

    let iconOptions = [
        "star.fill", "heart.fill", "flame.fill", "bolt.fill",
        "dumbbell.fill", "fork.knife", "cup.and.saucer.fill", "pills.fill",
        "pencil", "music.note", "sun.max.fill", "brain.head.profile"
    ]

    var trimmedTitle: String {
        title.trimmingCharacters(in: .whitespacesAndNewlines)
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Habit") {
                    TextField("e.g. Stretch for 10 minutes", text: $title)
                        .font(.system(size: 17, weight: .semibold))
                }

                Section("Icon") {
                    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 4), spacing: 14) {
                        ForEach(iconOptions, id: \.self) { icon in
                            Button {
                                selectedIcon = icon
                            } label: {
                                Image(systemName: icon)
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundStyle(selectedIcon == icon ? .white : Color(red: 0.18, green: 0.18, blue: 0.23))
                                    .frame(width: 50, height: 50)
                                    .background(
                                        Circle()
                                            .fill(selectedIcon == icon ? Color.green : Color(red: 0.92, green: 0.92, blue: 0.95))
                                    )
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(icon)
                        }
                    }
                    .padding(.vertical, 6)
                }
            }
            .navigationTitle("New Habit")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Add") {
                        onAdd(trimmedTitle, selectedIcon)
                        dismiss()
                    }
                    .disabled(trimmedTitle.isEmpty)
                }
            }
        }
    }
}

#Preview {
    AddHabitView(onAdd: { _, _ in })
}
