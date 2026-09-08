import SwiftData
import Foundation
import Observation

@Observable
final class TimelineViewModel {
    private let repo: MaintenanceRepository
    private(set) var groupedEntries: [(key: String, entries: [MaintenanceEntry])] = []

    init(context: ModelContext) {
        self.repo = MaintenanceRepository(context: context)
    }

    func load(vehicle: Vehicle) {
        let entries = repo.fetchEntries(for: vehicle)
        let grouped = Dictionary(grouping: entries, by: { $0.date.monthYear })
        groupedEntries = grouped
            .sorted { $0.key > $1.key }
            .map { (key: $0.key, entries: $0.value.sorted { $0.date > $1.date }) }
    }

    func deleteEntry(_ entry: MaintenanceEntry) {
        repo.deleteEntry(entry)
    }
}
