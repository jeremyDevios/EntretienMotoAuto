//
//  EntretienMotoAutoApp.swift
//  EntretienMotoAuto
//

import SwiftUI
import SwiftData
import UserNotifications

@main
struct EntretienMotoAutoApp: App {

    @State private var userDefaults = UserDefaultsManager.shared
    @State private var toastManager  = ToastManager.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(userDefaults)
                .environment(toastManager)
        }
        .modelContainer(PersistenceController.shared.container)
    }
}
