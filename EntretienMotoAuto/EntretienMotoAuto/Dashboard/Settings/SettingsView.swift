import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(ToastManager.self) private var toastManager

    @State private var viewModel: SettingsViewModel?
    @State private var showAddVehicle = false
    @State private var vehicleToUpdateMileage: Vehicle? = nil
    @State private var userDefaults = UserDefaultsManager.shared

    var body: some View {
        NavigationStack {
            List {
                // MARK: Véhicules Section
                Section {
                    let vm = getViewModel()
                    ForEach(vm.vehicles) { vehicle in
                        VehicleRowView(
                            vehicle: vehicle,
                            isActive: userDefaults.activeVehicleID == vehicle.id,
                            onSetActive: {
                                vm.setActiveVehicle(vehicle)
                                toastManager.show(.info("\(vehicle.displayName) sélectionné"))
                            },
                            onDelete: {
                                vm.deleteVehicle(vehicle)
                                toastManager.show(.info("Véhicule supprimé"))
                            },
                            onUpdateMileage: {
                                vehicleToUpdateMileage = vehicle
                            }
                        )
                        .listRowBackground(Color.appSurface)
                    }

                    Button {
                        showAddVehicle = true
                    } label: {
                        Label("Ajouter un véhicule", systemImage: "plus.circle.fill")
                            .foregroundStyle(Color._appAccentBright)
                    }
                    .listRowBackground(Color.appSurface)
                } header: {
                    Text("Mes véhicules")
                        .foregroundStyle(Color.secondary)
                }

                // MARK: Apparence Section
                Section {
                    Picker("Thème", selection: Binding(
                        get: { userDefaults.colorSchemePreference },
                        set: { userDefaults.colorSchemePreference = $0 }
                    )) {
                        Text("Système").tag(0)
                        Text("Clair").tag(1)
                        Text("Sombre").tag(2)
                    }
                    .pickerStyle(.menu)
                    .listRowBackground(Color.appSurface)
                } header: {
                    Text("Apparence")
                        .foregroundStyle(Color.secondary)
                }

                // MARK: À propos Section
                Section {
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundStyle(Color.secondary)
                    }
                    .listRowBackground(Color.appSurface)
                } header: {
                    Text("À propos")
                        .foregroundStyle(Color.secondary)
                }
            }
            .listStyle(.insetGrouped)
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .navigationTitle("Réglages")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(isPresented: $showAddVehicle) {
            AddVehicleSheetView { newVehicle in
                getViewModel().fetchVehicles()
                userDefaults.activeVehicleID = newVehicle.id
                toastManager.show(.success("\(newVehicle.displayName) ajouté"))
            }
        }
        .sheet(item: $vehicleToUpdateMileage) { vehicle in
            UpdateMileageView(vehicle: vehicle)
                .environment(toastManager)
                .presentationDetents([.medium])
        }
    }

    private func getViewModel() -> SettingsViewModel {
        if let vm = viewModel { return vm }
        let vm = SettingsViewModel(context: modelContext)
        vm.fetchVehicles()
        viewModel = vm
        return vm
    }
}

#Preview {
    SettingsView()
        .modelContainer(PersistenceController.preview.container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
        .preferredColorScheme(.dark)
}
