import SwiftData
import Foundation
import Observation

@Observable
final class CategorieViewModel {
    var vehicle: Vehicle?
    private let repo: MaintenanceRepository

    init(context: ModelContext) {
        self.repo = MaintenanceRepository(context: context)
    }

    func load(vehicle: Vehicle) {
        self.vehicle = vehicle
    }

    var upcomingItems: [ScheduledMaintenance] {
        guard let vehicle else { return [] }
        let km = vehicle.currentMileage
        return repo.fetchScheduled(for: vehicle)
            .filter { !$0.isOverdue(currentMileage: km) }
            .sorted { $0.wearPercentage(currentMileage: km) > $1.wearPercentage(currentMileage: km) }
            .prefix(5)
            .map { $0 }
    }

    var allWearItems: [ScheduledMaintenance] {
        guard let vehicle else { return [] }
        let km = vehicle.currentMileage
        return repo.fetchScheduled(for: vehicle)
            .sorted { $0.wearPercentage(currentMileage: km) > $1.wearPercentage(currentMileage: km) }
    }

    var overdueItems: [ScheduledMaintenance] {
        guard let vehicle else { return [] }
        let km = vehicle.currentMileage
        return repo.fetchScheduled(for: vehicle)
            .filter { $0.isOverdue(currentMileage: km) }
    }
}
