//
//  ContentView.swift
//  ToDoApplication CoreDataSUi
//
//  Created by Samyack on 18/05/26.
//

import SwiftUI
import CoreData

struct ContentView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @State private var isSheetPresented = false
    @State private var isSheetDetailPresented = false


    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \Item.priorityNum, ascending: true)],
        animation: .default)
    private var items: FetchedResults<Item>

    var body: some View {
        NavigationView {
            List {
                ForEach(items) { item in
                    NavigationLink {
                        ToDoDetailView(item: item)
                    } label: {
                        ToDoRowView(item: item)
                    }
                }
                .onDelete(perform: deleteItems)
            }
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    EditButton()
                }
                ToolbarItem {
                    Button {
                        isSheetPresented.toggle()
                    } label: {
                        Image(systemName: "plus")
                    }

                }
            }
            Text("Select an item")
        }
        .sheet(isPresented: $isSheetPresented) {
            AddTodo()
                .presentationDetents([.medium, .large])
                .presentationDragIndicator(.visible)
        }
        
    }



    //MARK: - Delete Item
    private func deleteItems(offsets: IndexSet) {
        withAnimation {
            offsets.map { items[$0] }.forEach(viewContext.delete)

            do {
                try viewContext.save()
            } catch {
                let nsError = error as NSError
                fatalError("Unresolved error \(nsError), \(nsError.userInfo)")
            }
        }
    }
}

struct ToDoRowView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @ObservedObject var item: Item
    var body: some View {
        HStack(spacing: 12) {
            Button {
                withAnimation {
                    item.isCompleted.toggle()
                    try? viewContext.save()
                }
            } label: {
                Image(systemName: item.isCompleted ? "checkmark.circle.fill" : "circle")
                    .font(.title2)
                    .foregroundColor(item.isCompleted ? .green : .gray)
            }
            .buttonStyle(.plain)

            VStack(alignment: .leading, spacing: 4) {
                Text(item.name ?? "")
                    .strikethrough(item.isCompleted)
                    .foregroundColor(item.isCompleted ? .secondary : .primary)
                priorityBadge
            }
        }
        .padding(.vertical, 4)
    }
    @ViewBuilder
    var priorityBadge: some View {
        let (label, color) = priorityInfo(item.priorityNum)
        Text(label)
            .font(.caption)
            .padding(.horizontal, 8)
            .padding(.vertical, 2)
            .background(color.opacity(0.15))
            .foregroundColor(color)
            .cornerRadius(8)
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
    ContentView().environment(\.managedObjectContext, PersistenceController.preview.container.viewContext)
}
