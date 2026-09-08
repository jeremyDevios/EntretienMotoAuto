import SwiftData
import Foundation
import Observation

@Observable
final class AddEntryViewModel {
    var selectedTemplateID: MaintenanceTemplateID? = nil
    var customTitle: String = ""
    var isRepair: Bool = false
    var date: Date = .now
    var mileageText: String = ""
    var costText: String = ""
    var notes: String = ""
    var updateScheduled: Bool = true

    var mileage: Int { Int(mileageText) ?? 0 }
    var cost: Double { Double(costText.replacingOccurrences(of: ",", with: ".")) ?? 0 }

    var isValid: Bool {
        selectedTemplateID != nil || !customTitle.trimmingCharacters(in: .whitespaces).isEmpty
    }

    func save(vehicle: Vehicle, context: ModelContext) {
        let repo = MaintenanceRepository(context: context)

        let entry = repo.addEntry(
            vehicle: vehicle,
            templateID: selectedTemplateID,
            customTitle: selectedTemplateID == nil ? customTitle : nil,
            date: date,
            mileage: mileage > 0 ? mileage : vehicle.currentMileage,
            cost: cost,
            notes: notes,
            isRepair: isRepair
        )

        // Update matching scheduled maintenance
        if updateScheduled, let tid = selectedTemplateID {
            let scheduled = repo.fetchScheduled(for: vehicle)
            if let match = scheduled.first(where: { $0.templateID == tid }) {
                match.lastDoneDate = date
                match.lastDoneMileage = entry.mileageAtEntry
                try? context.save()
            }
        }
    }
}
