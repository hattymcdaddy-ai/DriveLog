import Foundation

struct ExportRow: Codable, Identifiable {

    let id: UUID

    let date: Date

    let durationHours: Double

    let roadType: String

    let trafficLevel: String

    let timeOfDay: String

    let nightDriving: Bool
}
