//
//  TodoAppApp.swift
//  TodoApp
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI
import SwiftData

@main
struct TodoAppApp: App {
    var body: some Scene {
        WindowGroup {
            ListView()
        }
        .modelContainer(for: Item.self)
    }
}
