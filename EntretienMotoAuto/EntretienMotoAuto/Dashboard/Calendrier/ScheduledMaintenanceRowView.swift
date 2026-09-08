import SwiftUI

struct ScheduledMaintenanceRowView: View {
    let item: ScheduledMaintenance
    let currentMileage: Int
    let onMarkDone: () -> Void
    let onToggleNotification: () -> Void

    private var wear: Double { item.wearPercentage(currentMileage: currentMileage) }
    private var isOverdue: Bool { wear >= 1.0 }

    var body: some View {
        HStack(spacing: AppTheme.spacingMD) {
            // Icon
            ZStack {
                RoundedRectangle(cornerRadius: 10)
                    .fill(Color.wearColor(for: wear).opacity(0.15))
                    .frame(width: 44, height: 44)
                Image(systemName: item.iconName)
                    .font(.system(size: 18))
                    .foregroundStyle(Color.wearColor(for: wear))
            }

            VStack(alignment: .leading, spacing: 4) {
                Text(item.displayTitle)
                    .font(.appSubheadline)
                    .foregroundStyle(Color.primary)

                HStack(spacing: AppTheme.spacingXS) {
                    if let nextDate = item.nextDueDate() {
                        HStack(spacing: 3) {
                            Image(systemName: "calendar")
                                .font(.appCaption2)
                            Text(nextDate.shortMonthYear)
                                .font(.appCaption2)
                        }
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.appSurfaceSecondary))
                        .foregroundStyle(isOverdue ? Color(hex: "#FF3B3B") : Color.secondary)
                    }

                    if let nextKm = item.nextDueMileage(currentMileage: currentMileage) {
                        HStack(spacing: 3) {
                            Image(systemName: "gauge.medium")
                                .font(.appCaption2)
                            Text("\(nextKm) km")
                                .font(.appCaption2)
                        }
                        .padding(.horizontal, 6)
                        .padding(.vertical, 3)
                        .background(Capsule().fill(Color.appSurfaceSecondary))
                        .foregroundStyle(Color.secondary)
                    }
                }
            }

            Spacer()

            // Notification bell
            Button(action: onToggleNotification) {
                Image(systemName: item.notificationsEnabled ? "bell.fill" : "bell.slash")
                    .font(.system(size: 16))
                    .foregroundStyle(item.notificationsEnabled ? Color._appAccentBright : Color.secondary)
            }
            .buttonStyle(.plain)
        }
        .padding(AppTheme.spacingMD)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                .fill(Color.appSurface)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                        .stroke(isOverdue ? Color(hex: "#FF3B3B").opacity(0.4) : Color.clear, lineWidth: 1)
                )
        )
        .swipeActions(edge: .leading, allowsFullSwipe: true) {
            Button {
                HapticManager.shared.success()
                onMarkDone()
            } label: {
                Label("Fait", systemImage: "checkmark.circle.fill")
            }
            .tint(Color(hex: "#30C850"))
        }
    }
}

#Preview {
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    let sm = ScheduledMaintenance(templateID: .brakePads, intervalKm: 20000, intervalMonths: 24, lastDoneMileage: 4000, vehicle: vehicle)
    List {
        ScheduledMaintenanceRowView(
            item: sm,
            currentMileage: 12500,
            onMarkDone: {},
            onToggleNotification: {}
        )
    }
    .listStyle(.plain)
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
