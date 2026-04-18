//
//  RandomApp.swift
//  Random
//
//  Created by Mathieu Cardaropoli on 09/05/2025.
//

import SwiftUI

@main
struct RandomApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            MainView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
