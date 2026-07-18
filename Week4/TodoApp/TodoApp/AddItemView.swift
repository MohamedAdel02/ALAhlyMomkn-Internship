//
//  AddItemView.swift
//  TodoApp
//
//  Created by Mohamed Adel on 18/07/2026.
//

import SwiftUI
import SwiftData

struct AddItemView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    @State private var showsEmptyNameAlert = false
    @State private var item: Item
    @State private var oldCopyItem: Item?
    private let isEditing: Bool

    init() {
        self.item = Item(name: "", priority: .medium, isDone: false)
        self.isEditing = false
    }

    init(item: Item) {
        self.item = item
        self.oldCopyItem = Item(name: item.name, priority: item.priority, isDone: item.isDone)
        self.isEditing = true
    }

    var body: some View {
        NavigationStack {
            formView
                .navigationTitle(isEditing ? "Edit Item" : "Add Item")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .cancellationAction) {
                        
                        Button("Cancel") {
                            if isEditing, let oldCopyItem = oldCopyItem {
                                item.name = oldCopyItem.name
                                item.priority = oldCopyItem.priority
                                item.isDone = oldCopyItem.isDone
                            }
                            dismiss()
                        }

                    }
                    ToolbarItem(placement: .confirmationAction) {
                        Button("Save") {
                            if item.name.trimmingCharacters(in: .whitespaces).isEmpty {
                                showsEmptyNameAlert = true
                                return
                            }
                            if !isEditing {
                                modelContext.insert(item)
                            }
                            dismiss()
                        }
                    }
                }
                .alert("Name required", isPresented: $showsEmptyNameAlert) {
                    Button("OK", role: .cancel) { }
                } message: {
                    Text("Please enter a name before saving.")
                }
        }
    }
}

#Preview {
    AddItemView()
}

extension AddItemView {
    
    var formView: some View {
        Form {
            Section("Details") {
                TextField("Item name", text: $item.name)

                Picker("Priority", selection: $item.priority) {
                    ForEach(Priority.allCases, id: \.self) { priority in
                        Text(priority.rawValue.capitalized)
                    }
                }

                Toggle("Already done", isOn: $item.isDone)
            }
        }
    }
    
}
