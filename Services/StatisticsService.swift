import Foundation

struct StatisticsService {

    static func buildTotals(
        from sessions: [DriveSession]
    ) -> DrivingTotals {

        let totalHours = sessions.reduce(0) {
            $0 + $1.durationHours
        }

        let nighttimeHours = sessions
            .filter { $0.isNightDrive }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let daytimeHours = totalHours - nighttimeHours

        let highwayHours = sessions
            .filter { $0.roadType == .highway }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let cityHours = sessions
            .filter { $0.roadType == .city }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let residentialHours = sessions
            .filter { $0.roadType == .residential }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let ruralHours = sessions
            .filter { $0.roadType == .rural }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let lightTrafficHours = sessions
            .filter { $0.trafficLevel == .light }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let moderateTrafficHours = sessions
            .filter { $0.trafficLevel == .moderate }
            .reduce(0) {
                $0 + $1.durationHours
            }

        let heavyTrafficHours = sessions
            .filter { $0.trafficLevel == .heavy }
            .reduce(0) {
                $0 + $1.durationHours
            }

        return DrivingTotals(
            totalHours: totalHours,
            daytimeHours: daytimeHours,
            nighttimeHours: nighttimeHours,
            highwayHours: highwayHours,
            cityHours: cityHours,
            residentialHours: residentialHours,
            ruralHours: ruralHours,
            lightTrafficHours: lightTrafficHours,
            moderateTrafficHours: moderateTrafficHours,
            heavyTrafficHours: heavyTrafficHours
        )
    }
}
