import SwiftUI

// MARK: - Environment Key for Active Vehicle

struct ActiveVehicleKey: EnvironmentKey {
    static let defaultValue: Vehicle? = nil
}

extension EnvironmentValues {
    var activeVehicle: Vehicle? {
        get { self[ActiveVehicleKey.self] }
        set { self[ActiveVehicleKey.self] = newValue }
    }
}
