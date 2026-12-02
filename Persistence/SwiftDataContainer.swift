import Foundation
import SwiftData

enum SwiftDataContainer {

    static var shared: ModelContainer = {

        let schema = Schema([
            DriveSession.self
        ])

        let configuration = ModelConfiguration(
            schema: schema,
            isStoredInMemoryOnly: false
        )

        do {
            return try ModelContainer(
                for: schema,
                configurations: [configuration]
            )
        } catch {
            fatalError(
                "Failed to create ModelContainer: \(error)"
            )
        }
    }()
}
