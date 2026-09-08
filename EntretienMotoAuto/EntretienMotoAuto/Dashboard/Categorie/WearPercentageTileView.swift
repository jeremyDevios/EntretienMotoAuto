import SwiftUI

struct WearPercentageTileView: View {
    let item: ScheduledMaintenance
    let currentMileage: Int

    private var wear: Double { item.wearPercentage(currentMileage: currentMileage) }

    var body: some View {
        VStack(spacing: AppTheme.spacingXS) {
            CircularWearGaugeView(value: wear, size: 52, lineWidth: 5)

            Text(item.displayTitle)
                .font(.appCaption)
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .padding(AppTheme.spacingMD)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                .fill(Color.appSurface)
        )
    }
}

#Preview {
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    let sm1 = ScheduledMaintenance(templateID: .oilChange, intervalKm: 6000, intervalMonths: 12, lastDoneMileage: 8000, vehicle: vehicle)
    let sm2 = ScheduledMaintenance(templateID: .brakeFluid, intervalKm: 20000, intervalMonths: 24, lastDoneMileage: 2000, vehicle: vehicle)
    let sm3 = ScheduledMaintenance(templateID: .tireCheck, intervalKm: 10000, intervalMonths: 6, lastDoneMileage: 11000, vehicle: vehicle)
    LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: 3), spacing: 8) {
        WearPercentageTileView(item: sm1, currentMileage: 12500)
        WearPercentageTileView(item: sm2, currentMileage: 12500)
        WearPercentageTileView(item: sm3, currentMileage: 12500)
    }
    .padding()
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
