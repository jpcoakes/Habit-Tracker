//
//  Habit.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import Foundation

struct Habit: Identifiable {
    let id: Int
    let title: String
    let icon: String
    var isCompleted: Bool = false
}
