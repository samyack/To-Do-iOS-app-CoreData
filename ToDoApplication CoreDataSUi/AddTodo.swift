//
//  AddTodo.swift
//  ToDoApplication CoreDataSUi
//
//  Created by Samyack on 18/05/26.
//

import SwiftUI

struct AddTodo: View {
    
    @Environment(\.managedObjectContext) var viewContext
    @Environment(\.dismiss) var dismiss

    @State private var newTodo: String = ""
    @State private var priority: Int32 = 2
    
    var body: some View {
        VStack{
            TextField("Add new todo here...", text: $newTodo)
                .padding()
                .border(.gray, width: 2.0)
            VStack(alignment: .leading, spacing: 8) {
                Text("Priority")
                    .font(.headline)
                Picker("Priority", selection: $priority) {
                    Text("High").tag(Int32(1))
                    Text("Medium").tag(Int32(2))
                    Text("Low").tag(Int32(3))
                }
                .pickerStyle(.segmented)
            }
                Button {
                    withAnimation(.easeInOut(duration: 1.5)) {
                        guard !newTodo.isEmpty else { return }
                        addItem()
                        dismiss()
                    }
                } label: {
                    Text("Save")
                }
                .frame(minWidth: 0, maxWidth: .infinity)
                .padding(10)
                .background(newTodo.isEmpty ? Color.clear : Color.green)
                .foregroundColor(.white)
                .disabled(newTodo.isEmpty)
            
           
            Spacer()
        }
        .padding(30)
    }
    private func addItem() {
        withAnimation(.easeInOut(duration: 2)) {
            let newItem = Item(context: viewContext)
            newItem.id = UUID()
            newItem.name = newTodo
            newItem.isCompleted = false
            newItem.priorityNum = priority

            do {
                try viewContext.save()
            } catch {
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

#Preview {
    AddTodo()
}
