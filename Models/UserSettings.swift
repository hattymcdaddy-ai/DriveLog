import Foundation
import SwiftUI

@Observable
final class UserSettings {

    var requiredHours: Double = 50
    var requiredNightHours: Double = 10

    var enableNotifications: Bool = true
    var enablePDFExport: Bool = true

    init() {}
}
