import SwiftUI
import SwiftData

struct VehicleInfoTileView: View {
    let vehicle: Vehicle
    @State private var showMileageSheet = false
    @State private var mileageInput: String = ""

    @Environment(\.modelContext) private var modelContext

    var body: some View {
        ZStack(alignment: .bottomLeading) {
            // Background gradient card
            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                .fill(
                    LinearGradient(
                        colors: [Color._appAccent, Color._gradientEnd],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )

            // Bike image (right side)
            GeometryReader { geo in
                Image(vehicle.vehicleType.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: geo.size.width * 0.52)
                    .frame(maxWidth: .infinity, alignment: .trailing)
                    .padding(.trailing, AppTheme.spacingMD)
                    .padding(.bottom, AppTheme.spacingSM)
            }

            // Vehicle info (left side)
            VStack(alignment: .leading, spacing: AppTheme.spacingXS) {
                // Brand + model
                VStack(alignment: .leading, spacing: 2) {
                    Text(vehicle.brand.uppercased())
                        .font(.appCaption)
                        .fontWeight(.semibold)
                        .foregroundStyle(.white.opacity(0.85))
                    Text(vehicle.model.uppercased())
                        .font(.appTitle2)
                        .foregroundStyle(.white)
                }

                HStack(spacing: AppTheme.spacingSM) {
                    // Badge: controls
                    Label("Contrôles", systemImage: "checkmark.seal.fill")
                        .font(.appCaption2)
                        .foregroundStyle(.white.opacity(0.9))
                    Spacer()
                }

                Spacer().frame(height: AppTheme.spacingXS)

                // Mileage
                Button {
                    mileageInput = "\(vehicle.currentMileage)"
                    showMileageSheet = true
                } label: {
                    HStack(spacing: AppTheme.spacingXS) {
                        Image(systemName: "speedometer")
                            .font(.system(size: 12))
                        Text("Kilométrage")
                            .font(.appCaption2)
                        Spacer()
                        Text("\(vehicle.currentMileage) km")
                            .font(.appFootnote)
                            .fontWeight(.semibold)
                    }
                    .foregroundStyle(.white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(.white.opacity(0.2)))
                }
                .buttonStyle(.plain)
            }
            .padding(AppTheme.spacingMD)
        }
        .frame(height: 150)
        .shadow(color: Color._appAccent.opacity(0.35), radius: 12, x: 0, y: 4)
        .sheet(isPresented: $showMileageSheet) {
            UpdateMileageInlineSheet(vehicle: vehicle, mileageInput: $mileageInput)
                .presentationDetents([.height(300)])
        }
    }
}

// MARK: - Inline Mileage Update Sheet

private struct UpdateMileageInlineSheet: View {
    @Bindable var vehicle: Vehicle
    @Binding var mileageInput: String
    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext

    var body: some View {
        VStack(spacing: AppTheme.spacingLG) {
            Text("Mettre à jour le kilométrage")
                .font(.appTitle3)
                .foregroundStyle(Color.primary)

            TextField("Nouveau kilométrage", text: $mileageInput)
                .textFieldStyle(AppTextFieldStyle())
                .keyboardType(.numberPad)

            HStack(spacing: AppTheme.spacingMD) {
                Button("Annuler") { dismiss() }
                    .buttonStyle(SecondaryButtonStyle())
                Button("Enregistrer") {
                    if let newKm = Int(mileageInput), newKm >= vehicle.currentMileage {
                        vehicle.currentMileage = newKm
                        try? modelContext.save()
                        HapticManager.shared.success()
                        dismiss()
                    } else {
                        HapticManager.shared.error()
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
            }
        }
        .padding(AppTheme.spacingXL)
        .background(Color.appBackground.ignoresSafeArea())
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Vehicle.self, MaintenanceEntry.self, ScheduledMaintenance.self, configurations: config)
    let vehicle = Vehicle(brand: "Ducati", model: "Monster 820", year: 2022, currentMileage: 12500, vehicleType: .naked)
    VehicleInfoTileView(vehicle: vehicle)
        .modelContainer(container)
        .padding()
}

