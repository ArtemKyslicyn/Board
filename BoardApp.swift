//
//  BoardApp.swift
//  Board
//
//  Created by Artem Kislitsyn on 22.10.2025.
//

import SwiftUI
import SwiftData
import FeatureLogin

@main
struct BoardApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Item.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
//        let authService = FirebaseAuthService()
//               let store = Store(
//                   initialState: LoginState(),
//                   reducer: loginReducer,
//                   environment: LoginEnvironment(authService: authService)
//               )
//               
//               WindowGroup {
//                   LoginView(store: store)
//               }
//        .modelContainer(sharedModelContainer)
   //     }
        WindowGroup {
            ContentView()
                .modelContainer(sharedModelContainer)
        }
    }
}
