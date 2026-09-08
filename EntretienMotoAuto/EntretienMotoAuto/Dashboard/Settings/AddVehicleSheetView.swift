import SwiftUI
import SwiftData

struct AddVehicleSheetView: View {
    let onAdd: (Vehicle) -> Void

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    @State private var step: Int = 0
    @State private var selectedType: VehicleType = .roadster
    @State private var brand: String = ""
    @State private var modelName: String = ""
    @State private var year: Int = Calendar.current.component(.year, from: .now)
    @State private var mileageText: String = "0"

    private var canProceed: Bool {
        step < 2 || (!brand.isEmpty && !modelName.isEmpty)
    }

    var body: some View {
        NavigationStack {
            Group {
                switch step {
                case 0:
                    VehicleTypeSelectionView(selectedType: $selectedType)
                case 1:
                    BrandModelView(brand: $brand, modelName: $modelName, vehicleType: selectedType)
                default:
                    YearMileageView(
                        year: $year,
                        mileage: Binding(
                            get: { Int(mileageText) ?? 0 },
                            set: { mileageText = "\($0)" }
                        )
                    )
                }
            }
            .background(Color.appBackground)
            .navigationTitle(step == 0 ? "Type de véhicule" : step == 1 ? "Marque & Modèle" : "Détails")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Annuler") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button(step == 2 ? "Ajouter" : "Suivant") {
                        if step < 2 {
                            withAnimation(AppTheme.animationFast) { step += 1 }
                        } else {
                            saveVehicle()
                        }
                    }
                    .disabled(!canProceed)
                    .bold()
                    .foregroundStyle(canProceed ? Color._appAccentBright : Color.secondary)
                }
            }
        }
    }

    private func saveVehicle() {
        let repo = VehicleRepository(context: modelContext)
        let vehicle = repo.create(
            name: "",
            brand: brand,
            model: modelName,
            year: year,
            mileage: Int(mileageText) ?? 0,
            vehicleType: selectedType
        )
        HapticManager.shared.success()
        onAdd(vehicle)
        dismiss()
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Vehicle.self, MaintenanceEntry.self, ScheduledMaintenance.self, configurations: config)
    AddVehicleSheetView(onAdd: { _ in })
        .modelContainer(container)
        .preferredColorScheme(.dark)
}
