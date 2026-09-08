import SwiftData
import Foundation
import Observation

@Observable
final class MaintenanceRepository {

    private let context: ModelContext

    init(context: ModelContext) {
        self.context = context
    }

    // MARK: - Fetch Entries

    func fetchEntries(for vehicle: Vehicle) -> [MaintenanceEntry] {
        let id = vehicle.id
        let descriptor = FetchDescriptor<MaintenanceEntry>(
            predicate: #Predicate { $0.vehicle?.id == id },
            sortBy: [SortDescriptor(\.date, order: .reverse)]
        )
        return (try? context.fetch(descriptor)) ?? []
    }

    // MARK: - Fetch Scheduled

    func fetchScheduled(for vehicle: Vehicle) -> [ScheduledMaintenance] {
        let id = vehicle.id
        let descriptor = FetchDescriptor<ScheduledMaintenance>(
            predicate: #Predicate { $0.vehicle?.id == id }
        )
        return (try? context.fetch(descriptor)) ?? []
    }

    // MARK: - Add Entry

    @discardableResult
    func addEntry(
        vehicle: Vehicle,
        templateID: MaintenanceTemplateID?,
        customTitle: String?,
        date: Date,
        mileage: Int,
        cost: Double,
        notes: String,
        isRepair: Bool
    ) -> MaintenanceEntry {
        let entry = MaintenanceEntry(
            date: date,
            mileageAtEntry: mileage,
            templateID: templateID,
            customTitle: customTitle,
            notes: notes,
            cost: cost,
            isRepair: isRepair,
            vehicle: vehicle
        )
        context.insert(entry)

        // Update vehicle mileage if greater
        if mileage > vehicle.currentMileage {
            vehicle.currentMileage = mileage
        }

        save()
        return entry
    }

    // MARK: - Mark Done

    func markDone(
        item: ScheduledMaintenance,
        mileage: Int,
        date: Date = .now,
        notes: String = "",
        cost: Double = 0
    ) {
        guard let vehicle = item.vehicle else { return }

        item.lastDoneDate = date
        item.lastDoneMileage = mileage

        let entry = MaintenanceEntry(
            date: date,
            mileageAtEntry: mileage,
            templateID: item.templateID,
            customTitle: item.customTitle,
            notes: notes,
            cost: cost,
            isRepair: false,
            vehicle: vehicle
        )
        context.insert(entry)

        if mileage > vehicle.currentMileage {
            vehicle.currentMileage = mileage
        }

        save()
    }

    // MARK: - Delete Entry

    func deleteEntry(_ entry: MaintenanceEntry) {
        context.delete(entry)
        save()
    }

    // MARK: - Toggle Notification

    func toggleNotification(for item: ScheduledMaintenance) {
        item.notificationsEnabled.toggle()
        save()
    }

    // MARK: - Private

    private func save() {
        try? context.save()
    }
}
