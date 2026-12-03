import SwiftUI

struct MainTabView: View {

    var body: some View {

        TabView {

            Text("Dashboard")
                .tabItem {
                    Label("Dashboard", systemImage: "chart.bar.fill")
                }

            Text("Log Drive")
                .tabItem {
                    Label("Log Drive", systemImage: "plus.circle.fill")
                }

            Text("History")
                .tabItem {
                    Label("History", systemImage: "clock.fill")
                }

            Text("Settings")
                .tabItem {
                    Label("Settings", systemImage: "gear")
                }
        }
    }
}
