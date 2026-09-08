import SwiftData
import Foundation
import Observation

@Observable
final class CalendrierViewModel {
    var selectedSegment: Int = 0  // 0 = par date, 1 = par km
    private let repo: MaintenanceRepository
    private(set) var items: [ScheduledMaintenance] = []
    var vehicle: Vehicle?

    init(context: ModelContext) {
        self.repo = MaintenanceRepository(context: context)
    }

    func load(vehicle: Vehicle) {
        self.vehicle = vehicle
        items = repo.fetchScheduled(for: vehicle)
    }

    var sortedItems: [ScheduledMaintenance] {
        guard let vehicle else { return items }
        let km = vehicle.currentMileage
        if selectedSegment == 0 {
            return items.sorted { a, b in
                let da = a.nextDueDate() ?? .distantFuture
                let db = b.nextDueDate() ?? .distantFuture
                return da < db
            }
        } else {
            return items.sorted { a, b in
                let ka = a.nextDueMileage(currentMileage: km) ?? Int.max
                let kb = b.nextDueMileage(currentMileage: km) ?? Int.max
                return ka < kb
            }
        }
    }

    func toggleNotification(for item: ScheduledMaintenance) {
        repo.toggleNotification(for: item)
    }

    func markDone(item: ScheduledMaintenance, mileage: Int, date: Date, notes: String, cost: Double) {
        repo.markDone(item: item, mileage: mileage, date: date, notes: notes, cost: cost)
        if let vehicle { load(vehicle: vehicle) }
    }
}
