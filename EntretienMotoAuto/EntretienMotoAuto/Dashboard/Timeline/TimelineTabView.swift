import SwiftUI
import SwiftData

// Named TimelineTabView to avoid conflict with SwiftUI.TimelineView
struct TimelineTabView: View {
    @Environment(\.activeVehicle) private var activeVehicle
    @Environment(\.modelContext) private var modelContext

    @State private var viewModel: TimelineViewModel?

    var body: some View {
        NavigationStack {
            Group {
                if let vehicle = activeVehicle {
                    let vm = getViewModel(vehicle: vehicle)
                    if vm.groupedEntries.isEmpty {
                        EmptyStateView(
                            icon: "clock.arrow.circlepath",
                            title: "Aucun historique",
                            message: "Ajoutez votre premier entretien avec le bouton +."
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        List {
                            ForEach(vm.groupedEntries, id: \.key) { group in
                                Section(header: TimelineSectionHeader(title: group.key)) {
                                    ForEach(group.entries) { entry in
                                        TimelineEntryRowView(entry: entry) {
                                            HapticManager.shared.impact(.medium)
                                            vm.deleteEntry(entry)
                                            vm.load(vehicle: vehicle)
                                        }
                                        .listRowBackground(Color.appBackground)
                                        .listRowSeparator(.hidden)
                                        .listRowInsets(EdgeInsets())
                                    }
                                }
                            }
                        }
                        .listStyle(.plain)
                        .background(Color.appBackground)
                        .scrollContentBackground(.hidden)
                    }
                } else {
                    EmptyStateView(
                        icon: "motorcycle",
                        title: "Aucun véhicule",
                        message: "Ajoutez votre moto dans les réglages."
                    )
                }
            }
            .background(Color.appBackground)
            .navigationTitle("Historique")
            .navigationBarTitleDisplayMode(.large)
        }
        .onChange(of: activeVehicle?.id) { _, _ in
            if let vehicle = activeVehicle {
                viewModel?.load(vehicle: vehicle)
            }
        }
    }

    private func getViewModel(vehicle: Vehicle) -> TimelineViewModel {
        if let vm = viewModel { return vm }
        let vm = TimelineViewModel(context: modelContext)
        vm.load(vehicle: vehicle)
        viewModel = vm
        return vm
    }
}

#Preview {
    let container = PersistenceController.preview.container
    let vehicles = try! container.mainContext.fetch(FetchDescriptor<Vehicle>())
    let vehicle = vehicles.first
    TimelineTabView()
        .modelContainer(container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
        .environment(\.activeVehicle, vehicle)
        .preferredColorScheme(.dark)
}
