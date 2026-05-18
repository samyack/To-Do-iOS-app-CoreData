//
//  ToDoApplication_CoreDataSUiApp.swift
//  ToDoApplication CoreDataSUi
//
//  Created by Samyack on 18/05/26.
//

import SwiftUI

@main
struct ToDoApplication_CoreDataSUiApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
