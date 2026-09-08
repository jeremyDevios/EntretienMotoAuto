import SwiftUI

struct VehicleRowView: View {
    let vehicle: Vehicle
    let isActive: Bool
    let onSetActive: () -> Void
    let onDelete: () -> Void
    let onUpdateMileage: () -> Void

    @State private var showDeleteConfirm = false

    var body: some View {
        HStack(spacing: AppTheme.spacingMD) {
            // Vehicle type image
            Image(vehicle.vehicleType.imageName)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 36)
                .padding(.vertical, 4)

            VStack(alignment: .leading, spacing: 2) {
                Text(vehicle.displayName)
                    .font(.appSubheadline)
                    .foregroundStyle(Color.primary)
                Text("\(vehicle.year) · \(vehicle.currentMileage) km")
                    .font(.appCaption)
                    .foregroundStyle(Color.secondary)
            }

            Spacer()

            if isActive {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(Color._appAccentBright)
            }
        }
        .contentShape(Rectangle())
        .onTapGesture {
            HapticManager.shared.selection()
            onSetActive()
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button(role: .destructive) {
                showDeleteConfirm = true
            } label: {
                Label("Supprimer", systemImage: "trash")
            }

            Button(action: onUpdateMileage) {
                Label("Km", systemImage: "gauge.medium")
            }
            .tint(Color._appAccent)
        }
        .confirmationDialog("Supprimer \(vehicle.displayName) ?", isPresented: $showDeleteConfirm, titleVisibility: .visible) {
            Button("Supprimer", role: .destructive, action: onDelete)
            Button("Annuler", role: .cancel) {}
        } message: {
            Text("Toutes les données d'entretien seront supprimées.")
        }
    }
}

#Preview {
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    List {
        VehicleRowView(
            vehicle: vehicle,
            isActive: true,
            onSetActive: {},
            onDelete: {},
            onUpdateMileage: {}
        )
        VehicleRowView(
            vehicle: vehicle,
            isActive: false,
            onSetActive: {},
            onDelete: {},
            onUpdateMileage: {}
        )
    }
    .listStyle(.insetGrouped)
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
