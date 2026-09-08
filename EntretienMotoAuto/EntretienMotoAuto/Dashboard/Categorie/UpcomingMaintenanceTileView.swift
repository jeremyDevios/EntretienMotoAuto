import SwiftUI

struct UpcomingMaintenanceTileView: View {
    let item: ScheduledMaintenance
    let currentMileage: Int

    private var wear: Double { item.wearPercentage(currentMileage: currentMileage) }
    private var borderColor: Color { Color.wearColor(for: wear) }

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
            HStack {
                Image(systemName: item.iconName)
                    .font(.system(size: 20))
                    .foregroundStyle(borderColor)
                Spacer()
                CircularWearGaugeView(value: wear, size: 44, lineWidth: 4)
            }

            Text(item.displayTitle)
                .font(.appSubheadline)
                .foregroundStyle(Color.primary)
                .lineLimit(2)

            Spacer()

            // Next due info
            VStack(alignment: .leading, spacing: 2) {
                if let nextKm = item.nextDueMileage(currentMileage: currentMileage) {
                    HStack(spacing: 4) {
                        Image(systemName: "gauge.medium")
                            .font(.appCaption2)
                        Text("\(nextKm) km")
                            .font(.appCaption2)
                    }
                    .foregroundStyle(Color.secondary)
                }
                if let nextDate = item.nextDueDate() {
                    HStack(spacing: 4) {
                        Image(systemName: "calendar")
                            .font(.appCaption2)
                        Text(nextDate.shortFormatted)
                            .font(.appCaption2)
                    }
                    .foregroundStyle(Color.secondary)
                }
            }
        }
        .padding(AppTheme.spacingMD)
        .frame(width: 160, height: 160)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                .fill(Color.appSurface)
                .overlay(
                    RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                        .stroke(borderColor.opacity(0.5), lineWidth: 1.5)
                )
        )
    }
}

#Preview {
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    let sm = ScheduledMaintenance(templateID: .brakeFluid, intervalKm: 20000, intervalMonths: 24, lastDoneMileage: 5000, vehicle: vehicle)
    ScrollView(.horizontal) {
        HStack(spacing: AppTheme.spacingMD) {
            UpcomingMaintenanceTileView(item: sm, currentMileage: 12500)
                .frame(width: 160, height: 160)
        }
        .padding()
    }
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
