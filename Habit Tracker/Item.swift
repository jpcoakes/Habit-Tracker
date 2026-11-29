//
//  Item.swift
//  Habit Tracker
//
//  Created by Joel Coakes on 11/29/26.
//

import Foundation
import SwiftData

@Model
final class Item {
    var timestamp: Date
    
    init(timestamp: Date) {
        self.timestamp = timestamp
    }
}
