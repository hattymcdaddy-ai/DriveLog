import Foundation

enum TimeOfDay: String,
                CaseIterable,
                Codable,
                Identifiable {

    case morning = "Morning"
    case afternoon = "Afternoon"
    case evening = "Evening"
    case night = "Night"

    var id: String {
        rawValue
    }

    var icon: String {

        switch self {

        case .morning:
            return "sunrise"

        case .afternoon:
            return "sun.max"

        case .evening:
            return "sunset"

        case .night:
            return "moon.stars"
        }
    }
}
