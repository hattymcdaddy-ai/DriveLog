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
extension PreviewData {

    static func createSessions(
        in context: ModelContext
    ) {

        let sessions = [

            DriveSession(
                durationHours: 2.5,
                roadType: .highway,
                trafficLevel: .moderate,
                timeOfDay: .morning,
                isNightDrive: false,
                notes: "Interstate practice"
            ),

            DriveSession(
                durationHours: 1.5,
                roadType: .city,
                trafficLevel: .heavy,
                timeOfDay: .afternoon,
                isNightDrive: false,
                notes: "Downtown traffic"
            ),

            DriveSession(
                durationHours: 2.0,
                roadType: .residential,
                trafficLevel: .light,
                timeOfDay: .night,
                isNightDrive: true,
                notes: "Night driving"
            ),

            DriveSession(
                durationHours: 3.0,
                roadType: .rural,
                trafficLevel: .light,
                timeOfDay: .evening,
                isNightDrive: false,
                notes: "Country roads"
            )
        ]

        sessions.forEach {
            context.insert($0)
        }

        do {
            try context.save()
        } catch {
            print(
                "Preview save failed: \(error)"
            )
        }
    }
}
