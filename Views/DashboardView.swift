import SwiftUI
import SwiftData

struct DashboardView: View {

    @Query
    private var sessions: [DriveSession]

    private var totals: DrivingTotals {

        StatisticsService.buildTotals(
            from: sessions
        )
    }

    var body: some View {

        NavigationStack {

            List {

                Section("Progress") {

                    Text(
                        "Total Hours: \(totals.totalHours, specifier: "%.1f")"
                    )

                    Text(
                        "Day Hours: \(totals.daytimeHours, specifier: "%.1f")"
                    )

                    Text(
                        "Night Hours: \(totals.nighttimeHours, specifier: "%.1f")"
                    )
                }

                Section("Road Types") {

                    Text(
                        "Highway: \(totals.highwayHours, specifier: "%.1f")"
                    )

                    Text(
                        "City: \(totals.cityHours, specifier: "%.1f")"
                    )

                    Text(
                        "Residential: \(totals.residentialHours, specifier: "%.1f")"
                    )

                    Text(
                        "Rural: \(totals.ruralHours, specifier: "%.1f")"
                    )
                }
            }
            .navigationTitle("DriveLog")
        }
    }
}
