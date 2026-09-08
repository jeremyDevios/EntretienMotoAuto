import SwiftUI
import SwiftData

struct CalendrierView: View {
    @Environment(\.activeVehicle) private var activeVehicle
    @Environment(\.modelContext) private var modelContext
    @Environment(ToastManager.self) private var toastManager

    @State private var viewModel: CalendrierViewModel?
    @State private var selectedForMarkDone: ScheduledMaintenance? = nil

    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Segment control
                Picker("Tri", selection: Binding(
                    get: { viewModel?.selectedSegment ?? 0 },
                    set: { viewModel?.selectedSegment = $0 }
                )) {
                    Text("Par date").tag(0)
                    Text("Par km").tag(1)
                }
                .pickerStyle(.segmented)
                .padding(AppTheme.spacingMD)

                if let vehicle = activeVehicle {
                    let vm = getViewModel(vehicle: vehicle)
                    if vm.sortedItems.isEmpty {
                        EmptyStateView(
                            icon: "calendar",
                            title: "Aucun planning",
                            message: "Les entretiens planifiés apparaîtront ici."
                        )
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        ScrollView {
                            LazyVStack(spacing: AppTheme.spacingSM) {
                                ForEach(vm.sortedItems) { item in
                                    ScheduledMaintenanceRowView(
                                        item: item,
                                        currentMileage: vehicle.currentMileage,
                                        onMarkDone: { selectedForMarkDone = item },
                                        onToggleNotification: { vm.toggleNotification(for: item) }
                                    )
                                }
                            }
                            .padding(.horizontal, AppTheme.spacingMD)
                            .padding(.bottom, AppTheme.tabBarHeight + AppTheme.fabSize + AppTheme.spacingMD)
                        }
                    }
                } else {
                    EmptyStateView(
                        icon: "motorcycle",
                        title: "Aucun véhicule",
                        message: "Ajoutez votre moto dans les réglages."
                    )
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .background(Color.appBackground)
            .navigationTitle("Planning")
            .navigationBarTitleDisplayMode(.large)
        }
        .sheet(item: $selectedForMarkDone) { item in
            MarkDoneSheetView(item: item) { mileage, date, notes, cost in
                viewModel?.markDone(item: item, mileage: mileage, date: date, notes: notes, cost: cost)
                toastManager.show(.success("Entretien marqué comme effectué"))
            }
            .presentationDetents([.medium])
        }
        .onChange(of: activeVehicle?.id) { _, _ in
            if let vehicle = activeVehicle {
                viewModel?.load(vehicle: vehicle)
            }
        }
    }

    private func getViewModel(vehicle: Vehicle) -> CalendrierViewModel {
        if let vm = viewModel { return vm }
        let vm = CalendrierViewModel(context: modelContext)
        vm.load(vehicle: vehicle)
        viewModel = vm
        return vm
    }
}

// MARK: - Mark Done Sheet

struct MarkDoneSheetView: View {
    let item: ScheduledMaintenance
    let onSave: (Int, Date, String, Double) -> Void

    @State private var mileageText: String = ""
    @State private var date: Date = .now
    @State private var notes: String = ""
    @State private var costText: String = ""
    @Environment(\.dismiss) private var dismiss
    @Environment(\.activeVehicle) private var activeVehicle

    var body: some View {
        NavigationStack {
            Form {
                Section("Entretien effectué") {
                    HStack {
                        Image(systemName: item.iconName)
                            .foregroundStyle(Color._appAccentBright)
                        Text(item.displayTitle)
                            .font(.appHeadline)
                    }
                }

                Section("Détails") {
                    DatePicker("Date", selection: $date, displayedComponents: .date)
                        .environment(\.locale, Locale(identifier: "fr_FR"))

                    HStack {
                        Text("Kilométrage")
                        Spacer()
                        TextField("km", text: $mileageText)
                            .keyboardType(.numberPad)
                            .multilineTextAlignment(.trailing)
                    }

                    HStack {
                        Text("Coût (€)")
                        Spacer()
                        TextField("0", text: $costText)
                            .keyboardType(.decimalPad)
                            .multilineTextAlignment(.trailing)
                    }

                    TextField("Notes (optionnel)", text: $notes, axis: .vertical)
                        .lineLimit(3, reservesSpace: true)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color.appBackground)
            .navigationTitle("Marquer comme fait")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Enregistrer") {
                        let km = Int(mileageText) ?? (activeVehicle?.currentMileage ?? 0)
                        let cost = Double(costText.replacingOccurrences(of: ",", with: ".")) ?? 0
                        onSave(km, date, notes, cost)
                        dismiss()
                    }
                    .bold()
                    .foregroundStyle(Color._appAccentBright)
                }
            }
        }
        .onAppear {
            mileageText = "\(activeVehicle?.currentMileage ?? 0)"
        }
    }
}

#Preview {
    let container = PersistenceController.preview.container
    let vehicles = try! container.mainContext.fetch(FetchDescriptor<Vehicle>())
    let vehicle = vehicles.first
    CalendrierView()
        .modelContainer(container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
        .environment(\.activeVehicle, vehicle)
        .preferredColorScheme(.dark)
}
