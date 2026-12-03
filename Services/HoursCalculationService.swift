import Foundation

struct HoursCalculationService {

    static func totalHours(
        from sessions: [DriveSession]
    ) -> Double {

        sessions.reduce(0) {
            $0 + $1.durationHours
        }
    }

    static func nightHours(
        from sessions: [DriveSession]
    ) -> Double {

        sessions
            .filter { $0.isNightDrive }
            .reduce(0) {
                $0 + $1.durationHours
            }
    }

    static func dayHours(
        from sessions: [DriveSession]
    ) -> Double {

        totalHours(from: sessions) -
        nightHours(from: sessions)
    }
}
