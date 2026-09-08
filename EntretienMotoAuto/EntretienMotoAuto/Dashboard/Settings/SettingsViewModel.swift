import SwiftData
import Foundation
import Observation

@Observable
final class SettingsViewModel {
    private(set) var vehicles: [Vehicle] = []
    private let repo: VehicleRepository

    init(context: ModelContext) {
        self.repo = VehicleRepository(context: context)
    }

    func fetchVehicles() {
        vehicles = repo.fetchAll()
    }

    func deleteVehicle(_ vehicle: Vehicle) {
        repo.delete(vehicle: vehicle)
        fetchVehicles()
        // If deleted was active, reset
        if UserDefaultsManager.shared.activeVehicleID == vehicle.id {
            UserDefaultsManager.shared.activeVehicleID = vehicles.first?.id
        }
    }

    func setActiveVehicle(_ vehicle: Vehicle) {
        UserDefaultsManager.shared.activeVehicleID = vehicle.id
    }

    func createVehicle(name: String, brand: String, model: String, year: Int, mileage: Int, type: VehicleType) -> Vehicle {
        let v = repo.create(name: name, brand: brand, model: model, year: year, mileage: mileage, vehicleType: type)
        fetchVehicles()
        return v
    }
}
