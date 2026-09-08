import Foundation
import SwiftUI
import Observation

// MARK: - UserDefaultsManager

@Observable
final class UserDefaultsManager {

    static let shared = UserDefaultsManager()

    private let defaults = UserDefaults.standard

    // Keys
    private enum Key {
        static let hasCompletedOnboarding = "hasCompletedOnboarding"
        static let activeVehicleID        = "activeVehicleID"
        static let colorSchemePreference  = "colorSchemePreference"
    }

    // MARK: - Properties

    var hasCompletedOnboarding: Bool {
        get { defaults.bool(forKey: Key.hasCompletedOnboarding) }
        set { defaults.set(newValue, forKey: Key.hasCompletedOnboarding) }
    }

    var activeVehicleIDString: String {
        get { defaults.string(forKey: Key.activeVehicleID) ?? "" }
        set { defaults.set(newValue, forKey: Key.activeVehicleID) }
    }

    /// 0 = system, 1 = light, 2 = dark
    var colorSchemePreference: Int {
        get { defaults.integer(forKey: Key.colorSchemePreference) }
        set { defaults.set(newValue, forKey: Key.colorSchemePreference) }
    }

    // MARK: - Computed

    var activeVehicleID: UUID? {
        get { UUID(uuidString: activeVehicleIDString) }
        set { activeVehicleIDString = newValue?.uuidString ?? "" }
    }

    var preferredColorScheme: ColorScheme? {
        switch colorSchemePreference {
        case 1: return .light
        case 2: return .dark
        default: return nil
        }
    }

    private init() {}
}