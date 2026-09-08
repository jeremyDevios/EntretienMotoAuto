import SwiftUI

struct TimelineEntryRowView: View {
    let entry: MaintenanceEntry
    let onDelete: () -> Void

    var body: some View {
        HStack(alignment: .top, spacing: AppTheme.spacingMD) {
            // Timeline indicator
            VStack(spacing: 0) {
                Circle()
                    .fill(Color._appAccentBright)
                    .frame(width: 10, height: 10)
                    .padding(.top, 5)

                Rectangle()
                    .fill(Color._appAccent.opacity(0.3))
                    .frame(width: 2)
            }
            .frame(width: 10)

            // Content
            VStack(alignment: .leading, spacing: 4) {
                HStack {
                    Image(systemName: entry.categoryIcon)
                        .font(.system(size: 14))
                        .foregroundStyle(Color._appAccentBright)

                    Text(entry.displayTitle)
                        .font(.appSubheadline)
                        .foregroundStyle(Color.primary)

                    Spacer()

                    if entry.cost > 0 {
                        Text(String(format: "%.0f €", entry.cost))
                            .font(.appCaption)
                            .foregroundStyle(Color.secondary)
                    }
                }

                HStack(spacing: AppTheme.spacingSM) {
                    Label(entry.date.humanReadableRelative, systemImage: "calendar")
                        .font(.appCaption)
                        .foregroundStyle(Color.secondary)

                    Label("\(entry.mileageAtEntry) km", systemImage: "gauge.medium")
                        .font(.appCaption)
                        .foregroundStyle(Color.secondary)

                    if entry.isRepair {
                        Text("Réparation")
                            .font(.appCaption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Capsule().fill(Color(hex: "#FF3B3B").opacity(0.15)))
                            .foregroundStyle(Color(hex: "#FF3B3B"))
                    }
                }

                if !entry.notes.isEmpty {
                    Text(entry.notes)
                        .font(.appCaption)
                        .foregroundStyle(Color.secondary)
                        .lineLimit(2)
                }
            }
            .padding(AppTheme.spacingSM + 4)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                    .fill(Color.appSurface)
            )
        }
        .padding(.leading, AppTheme.spacingMD)
        .padding(.trailing, AppTheme.spacingMD)
        .swipeActions(edge: .trailing) {
            Button(role: .destructive, action: onDelete) {
                Label("Supprimer", systemImage: "trash")
            }
        }
    }
}

#Preview {
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    let entry = MaintenanceEntry(date: .now, mileageAtEntry: 12500, templateID: .oilChange, notes: "Vidange faite avec filtre", cost: 35.0, vehicle: vehicle)
    List {
        TimelineEntryRowView(entry: entry, onDelete: {})
    }
    .listStyle(.plain)
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
