import SwiftUI
import SwiftData

struct CategorieView: View {
    @Environment(\.activeVehicle) private var activeVehicle
    @Environment(\.modelContext) private var modelContext

    @State private var viewModel: CategorieViewModel?

    private let tileColumns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: AppTheme.spacingLG) {
                    if let vehicle = activeVehicle {
                        let vm = getViewModel()

                        // Vehicle info tile
                        VehicleInfoTileView(vehicle: vehicle)
                            .padding(.horizontal, AppTheme.spacingMD)

                        // Upcoming section
                        let upcoming = vm.upcomingItems
                        if !upcoming.isEmpty {
                            VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                                Text("Bientôt dû")
                                    .font(.appHeadline)
                                    .foregroundStyle(Color.primary)
                                    .padding(.horizontal, AppTheme.spacingMD)

                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: AppTheme.spacingSM) {
                                        ForEach(upcoming) { item in
                                            UpcomingMaintenanceTileView(
                                                item: item,
                                                currentMileage: vehicle.currentMileage
                                            )
                                        }
                                    }
                                    .padding(.horizontal, AppTheme.spacingMD)
                                }
                            }
                        }

                        // Overdue section
                        let overdue = vm.overdueItems
                        if !overdue.isEmpty {
                            VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                                Label("En retard", systemImage: "exclamationmark.triangle.fill")
                                    .font(.appHeadline)
                                    .foregroundStyle(Color.appDanger)
                                    .padding(.horizontal, AppTheme.spacingMD)

                                ScrollView(.horizontal, showsIndicators: false) {
                                    HStack(spacing: AppTheme.spacingSM) {
                                        ForEach(overdue) { item in
                                            UpcomingMaintenanceTileView(
                                                item: item,
                                                currentMileage: vehicle.currentMileage
                                            )
                                        }
                                    }
                                    .padding(.horizontal, AppTheme.spacingMD)
                                }
                            }
                        }

                        // All wear items grid
                        let allWear = vm.allWearItems
                        if !allWear.isEmpty {
                            VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                                Text("État des pièces")
                                    .font(.appHeadline)
                                    .foregroundStyle(Color.primary)
                                    .padding(.horizontal, AppTheme.spacingMD)

                                LazyVGrid(columns: tileColumns, spacing: AppTheme.spacingSM) {
                                    ForEach(allWear) { item in
                                        WearPercentageTileView(
                                            item: item,
                                            currentMileage: vehicle.currentMileage
                                        )
                                    }
                                }
                                .padding(.horizontal, AppTheme.spacingMD)
                            }
                        }

                    } else {
                        EmptyStateView(
                            icon: "motorcycle",
                            title: "Aucun véhicule",
                            message: "Ajoutez votre moto dans les réglages."
                        )
                        .frame(maxWidth: .infinity)
                        .padding(.top, 80)
                    }
                }
                .padding(.bottom, AppTheme.tabBarHeight + AppTheme.fabSize + AppTheme.spacingMD)
            }
            .background(Color.appBackground)
            .navigationTitle("Etat de la moto")
            .navigationBarTitleDisplayMode(.large)
        }
    }

    private func getViewModel() -> CategorieViewModel {
        if let vm = viewModel {
            if let vehicle = activeVehicle { vm.load(vehicle: vehicle) }
            return vm
        }
        let vm = CategorieViewModel(context: modelContext)
        if let vehicle = activeVehicle { vm.load(vehicle: vehicle) }
        viewModel = vm
        return vm
    }
}

#Preview {
    let container = PersistenceController.preview.container
    let vehicles = try! container.mainContext.fetch(FetchDescriptor<Vehicle>())
    let vehicle = vehicles.first
    CategorieView()
        .modelContainer(container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
        .environment(\.activeVehicle, vehicle)
}

