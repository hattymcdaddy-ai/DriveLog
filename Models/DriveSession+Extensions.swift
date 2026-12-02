import Foundation

extension DriveSession {

    var roadType: RoadType {

        get {
            RoadType(
                rawValue: roadTypeRawValue
            ) ?? .city
        }

        set {
            roadTypeRawValue = newValue.rawValue
        }
    }

    var trafficLevel: TrafficLevel {

        get {
            TrafficLevel(
                rawValue: trafficLevelRawValue
            ) ?? .moderate
        }

        set {
            trafficLevelRawValue = newValue.rawValue
        }
    }

    var timeOfDay: TimeOfDay {

        get {
            TimeOfDay(
                rawValue: timeOfDayRawValue
            ) ?? .afternoon
        }

        set {
            timeOfDayRawValue = newValue.rawValue
        }
    }
}
