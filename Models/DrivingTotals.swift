import Foundation

struct DrivingTotals {

    let totalHours: Double
    let daytimeHours: Double
    let nighttimeHours: Double

    let highwayHours: Double
    let cityHours: Double
    let residentialHours: Double
    let ruralHours: Double

    let lightTrafficHours: Double
    let moderateTrafficHours: Double
    let heavyTrafficHours: Double

    static let empty = DrivingTotals(
        totalHours: 0,
        daytimeHours: 0,
        nighttimeHours: 0,
        highwayHours: 0,
        cityHours: 0,
        residentialHours: 0,
        ruralHours: 0,
        lightTrafficHours: 0,
        moderateTrafficHours: 0,
        heavyTrafficHours: 0
    )
}
