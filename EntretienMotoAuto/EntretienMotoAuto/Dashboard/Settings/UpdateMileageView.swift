import SwiftUI
import SwiftData

struct UpdateMileageView: View {
    @Bindable var vehicle: Vehicle
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(ToastManager.self) private var toastManager

    @State private var mileageText: String = ""
    @State private var hasError: Bool = false

    var body: some View {
        NavigationStack {
            VStack(spacing: AppTheme.spacingLG) {
                Spacer()

                VStack(spacing: AppTheme.spacingXS) {
                    Text(vehicle.displayName)
                        .font(.appTitle3)
                        .foregroundStyle(Color.primary)
                    Text("Kilométrage actuel : \(vehicle.currentMileage) km")
                        .font(.appSubheadline)
                        .foregroundStyle(Color.secondary)
                }

                TextField("Nouveau kilométrage", text: $mileageText)
                    .textFieldStyle(AppTextFieldStyle())
                    .keyboardType(.numberPad)
                    .padding(.horizontal, AppTheme.spacingMD)
                    .onChange(of: mileageText) { _, _ in hasError = false }

                if hasError {
                    Text("Le kilométrage doit être ≥ au kilométrage actuel.")
                        .font(.appCaption)
                        .foregroundStyle(Color(hex: "#FF3B3B"))
                }

                HStack(spacing: AppTheme.spacingMD) {
                    Button("Annuler") { dismiss() }
                        .buttonStyle(SecondaryButtonStyle())
                    Button("Enregistrer") {
                        guard let new = Int(mileageText), new >= vehicle.currentMileage else {
                            HapticManager.shared.error()
                            hasError = true
                            return
                        }
                        vehicle.currentMileage = new
                        try? modelContext.save()
                        HapticManager.shared.success()
                        toastManager.show(.success("Kilométrage mis à jour"))
                        dismiss()
                    }
                    .buttonStyle(PrimaryButtonStyle())
                }
                .padding(.horizontal, AppTheme.spacingMD)

                Spacer()
            }
            .background(Color.appBackground.ignoresSafeArea())
            .navigationTitle("Kilométrage")
            .navigationBarTitleDisplayMode(.inline)
        }
        .onAppear { mileageText = "\(vehicle.currentMileage)" }
    }
}

#Preview {
    @Previewable @State var vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Vehicle.self, MaintenanceEntry.self, ScheduledMaintenance.self, configurations: config)
    UpdateMileageView(vehicle: vehicle)
        .modelContainer(container)
        .environment(ToastManager.shared)
        .preferredColorScheme(.dark)
}
