import Foundation
import SwiftData

@MainActor
final class SessionRepository {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    func add(
        _ session: DriveSession
    ) throws {

        context.insert(session)

        try context.save()
    }

    func delete(
        _ session: DriveSession
    ) throws {

        context.delete(session)

        try context.save()
    }

    func save() throws {
        try context.save()
    }
}
