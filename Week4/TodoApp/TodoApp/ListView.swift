//
//  ListView.swift
//  TodoApp
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI
import SwiftData

enum Action: Identifiable, Hashable {
    case add
    case edit(Item)

    var id: Self { self }
}

struct ListView: View {
    
    @Environment(\.modelContext) private var modelContext
    @Query private var items: [Item]
    @State private var action: Action?

    var body: some View {
        NavigationStack {
            List {
                ForEach(items) { item in
                    ListCell(item: item)
                        .contentShape(Rectangle())
                        .onTapGesture {
                            action = .edit(item)
                        }
                }
                .onDelete { offsets in
                    for index in offsets {
                        modelContext.delete(items[index])
                    }
                }
            }
            .navigationTitle("My List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        action = .add
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(item: $action) { sheet in
                switch sheet {
                case .add:
                    AddItemView()
                case .edit(let item):
                    AddItemView(item: item)
                }
            }
        }
    }
}

#Preview {
    ListView()
}
