//
//  ListCell.swift
//  TodoApp
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI

struct ListCell: View {
    
    let item: Item
    
    var body: some View {
        
        HStack {
            Text(item.name)
            Spacer()
            Text(item.priority.rawValue.capitalized)
                .foregroundStyle(.secondary)
            if item.isDone {
                Image(systemName: "checkmark")
            }
        }
    }
}

#Preview {
    ListCell(item: Item(name: "This is item", priority: .medium, isDone: true))
}
