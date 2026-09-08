//
//  RootView.swift
//  EntretienMotoAuto
//

import SwiftUI
import SwiftData

struct RootView: View {
    @Environment(UserDefaultsManager.self) private var userDefaults

    var body: some View {
        Group {
            if userDefaults.hasCompletedOnboarding {
                DashboardView()
            } else {
                OnboardingCoordinatorView {
                    userDefaults.hasCompletedOnboarding = true
                }
            }
        }
        .preferredColorScheme(userDefaults.preferredColorScheme)
        .task {
            await NotificationManager.shared.requestAuthorization()
        }
    }
}

#Preview {
    RootView()
        .modelContainer(PersistenceController.preview.container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
}
