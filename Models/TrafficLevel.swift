import Foundation

enum TrafficLevel: String, CaseIterable, Codable, Identifiable {

    case light = "Light"
    case moderate = "Moderate"
    case heavy = "Heavy"

    var id: String {
        rawValue
    }

    var colorName: String {

        switch self {

        case .light:
            return "green"

        case .moderate:
            return "orange"

        case .heavy:
            return "red"
        }
    }
}
