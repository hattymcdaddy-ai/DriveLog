import Foundation
import SwiftData

@MainActor
enum PreviewData {

    static var container: ModelContainer {

        let configuration = ModelConfiguration(
            isStoredInMemoryOnly: true
        )

        do {

            let container = try ModelContainer(
                for: DriveSession.self,
                configurations: configuration
            )

            let context = container.mainContext

            createSessions(
                in: context
            )

            return container

        } catch {

            fatalError(
                "Unable to create preview container: \(error)"
            )
        }
    }
}
