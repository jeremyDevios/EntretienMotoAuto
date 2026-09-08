import SwiftUI
import SwiftData

struct DashboardView: View {
    @Query private var vehicles: [Vehicle]
    @Environment(UserDefaultsManager.self) private var userDefaults
    @Environment(ToastManager.self) private var toastManager

    @State private var selectedTab: Int = 0
    @State private var showAddEntry = false

    private var activeVehicle: Vehicle? {
        if let id = userDefaults.activeVehicleID {
            return vehicles.first { $0.id == id }
        }
        return vehicles.first
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.appBackground.ignoresSafeArea()

            TabView(selection: $selectedTab) {
                CategorieView()
                    .tabItem {
                        Label("Etat", systemImage: "gauge.open.with.lines.needle.33percent")
                    }
                    .tag(0)

                TimelineTabView()
                    .tabItem {
                        Label("Historique", systemImage: "clock.arrow.circlepath")
                    }
                    .tag(1)

                CalendrierView()
                    .tabItem {
                        Label("Planning", systemImage: "calendar")
                    }
                    .tag(2)

                SettingsView()
                    .tabItem {
                        Label("Réglages", systemImage: "gear")
                    }
                    .tag(3)
            }
            .environment(\.activeVehicle, activeVehicle)
            .tint(Color._appAccent)

            // Floating Action Button
            if selectedTab != 3 {
                VStack {
                    Spacer()
                    HStack {
                        Spacer()
                        Button {
                            HapticManager.shared.impact()
                            showAddEntry = true
                        } label: {
                            Image(systemName: "plus")
                                .font(.system(size: 22, weight: .bold))
                                .foregroundStyle(.white)
                                .frame(width: AppTheme.fabSize, height: AppTheme.fabSize)
                                .background(Circle().fill(Color.accentGradient))
                                .shadow(color: Color._appAccent.opacity(0.5), radius: 12, x: 0, y: 4)
                        }
                        .padding(.trailing, AppTheme.spacingMD)
                        .padding(.bottom, AppTheme.tabBarHeight + AppTheme.spacingMD)
                    }
                }
                .ignoresSafeArea(edges: .bottom)
            }

            // Toast overlay
            VStack {
                ToastView()
                    .padding(.top, 60)
                Spacer()
            }
            .animation(AppTheme.animationFast, value: toastManager.current != nil)
        }
        .sheet(isPresented: $showAddEntry) {
            if let vehicle = activeVehicle {
                AddEntryView(vehicle: vehicle)
            }
        }
    }
}

#Preview {
    DashboardView()
        .modelContainer(PersistenceController.preview.container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
}

