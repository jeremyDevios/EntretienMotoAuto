import SwiftUI
import SwiftData
import Observation

@Observable
final class OnboardingViewModel {
    var selectedType: VehicleType = .roadster
    var brand: String = ""
    var modelName: String = ""
    var year: Int = Calendar.current.component(.year, from: .now)
    var mileage: Int = 0

    var canAdvance: Bool {
        !brand.trimmingCharacters(in: .whitespaces).isEmpty &&
        !modelName.trimmingCharacters(in: .whitespaces).isEmpty
    }

    var vehicleSummary: String {
        "\(brand) \(modelName) \(year) — \(mileage) km"
    }

    @MainActor
    func saveAndFinish(context: ModelContext) {
        let repo = VehicleRepository(context: context)
        let vehicle = repo.create(
            name: "",
            brand: brand,
            model: modelName,
            year: year,
            mileage: mileage,
            vehicleType: selectedType
        )

        // Set as active vehicle
        UserDefaultsManager.shared.activeVehicleID = vehicle.id
    }
}
