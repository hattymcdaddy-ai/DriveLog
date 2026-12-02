import Foundation
import SwiftData

@Model
final class DriveSession {

    @Attribute(.unique)
    var id: UUID

    var date: Date

    var durationHours: Double

    var roadTypeRawValue: String

    var trafficLevelRawValue: String

    var timeOfDayRawValue: String

    var isNightDrive: Bool

    var notes: String

    var createdAt: Date

    var updatedAt: Date

    init(
        id: UUID = UUID(),
        date: Date = .now,
        durationHours: Double,
        roadType: RoadType,
        trafficLevel: TrafficLevel,
        timeOfDay: TimeOfDay,
        isNightDrive: Bool,
        notes: String = ""
    ) {
        self.id = id
        self.date = date
        self.durationHours = durationHours

        self.roadTypeRawValue = roadType.rawValue
        self.trafficLevelRawValue = trafficLevel.rawValue
        self.timeOfDayRawValue = timeOfDay.rawValue

        self.isNightDrive = isNightDrive

        self.notes = notes

        self.createdAt = .now
        self.updatedAt = .now
    }
}
