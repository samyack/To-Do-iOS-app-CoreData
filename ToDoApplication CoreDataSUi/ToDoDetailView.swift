//
//  ToDoDetailView.swift
//  ToDoApplication CoreDataSUi
//
//  Created by Samyack on 18/05/26.
//

import SwiftUI

struct ToDoDetailView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @ObservedObject var item: Item

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Task")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .textCase(.uppercase)
                Text(item.name ?? "")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .strikethrough(item.isCompleted)
            }

            Divider()

            HStack {
                Text("Status")
                    .foregroundColor(.secondary)
                Spacer()
                Toggle("", isOn: Binding(
                    get: { item.isCompleted },
                    set: { newValue in
                        withAnimation {
                            item.isCompleted = newValue
                            try? viewContext.save()
                        }
                    }
                ))
                .labelsHidden()
                Text(item.isCompleted ? "Complete" : "Incomplete")
                    .foregroundColor(item.isCompleted ? .green : .secondary)
                    .font(.subheadline)
            }

            HStack {
                Text("Priority")
                    .foregroundColor(.secondary)
                Spacer()
                let (label, color) = priorityInfo(item.priorityNum)
                Text(label)
                    .fontWeight(.medium)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 4)
                    .background(color.opacity(0.15))
                    .foregroundColor(color)
                    .cornerRadius(10)
            }

            Spacer()
        }
        .padding()
        .navigationTitle("Todo Detail")
        .navigationBarTitleDisplayMode(.inline)
    }
    func priorityInfo(_ num: Int32) -> (String, Color) {
        switch num {
        case 1: return ("High", .red)
        case 2: return ("Medium", .orange)
        default: return ("Low", .blue)
        }
    }
}

#Preview {
    let context = PersistenceController.preview.container.viewContext
    let item = Item(context: context)
    item.id = UUID()
    item.name = "Buy groceries"
    item.isCompleted = false
    item.priorityNum = 1
    return NavigationView {
        ToDoDetailView(item: item)
    }
    .environment(\.managedObjectContext, context)
}
