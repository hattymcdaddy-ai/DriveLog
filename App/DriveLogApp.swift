import SwiftUI
import SwiftData

@main
struct DriveLogApp: App {

    var body: some Scene {

        WindowGroup {

            MainTabView()
        }
        .modelContainer(
            SwiftDataContainer.shared
        )
    }
}

