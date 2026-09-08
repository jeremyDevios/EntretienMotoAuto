import SwiftData
import Foundation
import Observation

@Observable
final class VehicleRepository {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: - Fetch

    func fetchAll() -> [Vehicle] {
        let descriptor = FetchDescriptor<Vehicle>(sortBy: [SortDescriptor(\.createdAt)])
        return (try? context.fetch(descriptor)) ?? []
    }

    func fetch(by id: UUID) -> Vehicle? {
        let descriptor = FetchDescriptor<Vehicle>(predicate: #Predicate { $0.id == id })
        return try? context.fetch(descriptor).first
    }

    // MARK: - Create

    @discardableResult
    func create(
        name: String,
        brand: String,
        model: String,
        year: Int,
        mileage: Int,
        vehicleType: VehicleType,
        accentColorHex: String = "#7B5EA7"
    ) -> Vehicle {
        let vehicle = Vehicle(
            name: name,
            brand: brand,
            model: model,
            year: year,
            currentMileage: mileage,
            vehicleType: vehicleType,
            accentColorHex: accentColorHex
        )
        context.insert(vehicle)

        // Create default scheduled maintenance items
        for tid in vehicleType.defaultTemplateIDs {
            if let t = MaintenanceTemplate.template(for: tid) {
                let item = ScheduledMaintenance(
                    templateID: tid,
                    intervalKm: t.defaultIntervalKm,
                    intervalMonths: t.defaultIntervalMonths,
                    vehicle: vehicle
                )
                context.insert(item)
            }
        }

        save()
        return vehicle
    }

    // MARK: - Update

    func updateMileage(vehicle: Vehicle, newMileage: Int) {
        vehicle.currentMileage = newMileage
        save()
    }

    // MARK: - Delete

    func delete(vehicle: Vehicle) {
        context.delete(vehicle)
        save()
    }

    // MARK: - Private

    private func save() {
        try? context.save()
    }
}
