//
//  Assessment_3App.swift
//  Assessment-3
//
//  Created by shiva on 12/09/25.
//

import SwiftUI

@main
struct Assessment_3App: App {
    let persistenceController = PersistenceController.shared
    var body: some Scene {
        WindowGroup {
            TodoListView() .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
