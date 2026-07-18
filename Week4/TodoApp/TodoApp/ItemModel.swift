//
//  Item.swift
//  TodoApp
//
//  Created by Mohamed Adel on 18/07/2026.
//

import Foundation
import SwiftData

enum Priority: String, CaseIterable, Codable {
    case low
    case medium
    case high
}

@Model
class Item: Identifiable {
    var id = UUID()
    var name: String
    var priority: Priority
    var isDone: Bool = false
    
    init(name: String, priority: Priority, isDone: Bool) {
        self.name = name
        self.priority = priority
        self.isDone = isDone
    }
}
