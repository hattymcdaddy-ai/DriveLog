import Foundation

enum RoadType: String, CaseIterable, Codable, Identifiable {

    case highway = "Highway"
    case city = "City"
    case residential = "Residential"
    case rural = "Rural"

    var id: String {
        rawValue
    }

    var icon: String {
        switch self {
        case .highway:
            return "road.lanes"

        case .city:
            return "building.2"

        case .residential:
            return "house"

        case .rural:
            return "leaf"
        }
    }
}
