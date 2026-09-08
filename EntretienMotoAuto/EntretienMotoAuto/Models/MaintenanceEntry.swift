import Foundation
import SwiftData

@Model
final class MaintenanceEntry {
    var id: UUID
    var date: Date
    var mileageAtEntry: Int
    var templateIDRaw: String?
    var customTitle: String?
    var notes: String
    var cost: Double
    var isRepair: Bool
    var createdAt: Date

    var vehicle: Vehicle?

    var templateID: MaintenanceTemplateID? {
        get {
            guard let raw = templateIDRaw else { return nil }
            return MaintenanceTemplateID(rawValue: raw)
        }
        set { templateIDRaw = newValue?.rawValue }
    }

    var displayTitle: String {
        if let tid = templateID, let template = MaintenanceTemplate.template(for: tid) {
            return template.localizedName
        }
        return customTitle ?? "Entretien"
    }

    var categoryIcon: String {
        if let tid = templateID, let template = MaintenanceTemplate.template(for: tid) {
            return template.iconName
        }
        return "wrench.and.screwdriver"
    }

    var category: MaintenanceCategory {
        if let tid = templateID, let template = MaintenanceTemplate.template(for: tid) {
            return template.category
        }
        return .general
    }

    init(
        id: UUID = UUID(),
        date: Date = .now,
        mileageAtEntry: Int,
        templateID: MaintenanceTemplateID? = nil,
        customTitle: String? = nil,
        notes: String = "",
        cost: Double = 0,
        isRepair: Bool = false,
        vehicle: Vehicle? = nil
    ) {
        self.id = id
        self.date = date
        self.mileageAtEntry = mileageAtEntry
        self.templateIDRaw = templateID?.rawValue
        self.customTitle = customTitle
        self.notes = notes
        self.cost = cost
        self.isRepair = isRepair
        self.createdAt = Date()
        self.vehicle = vehicle
    }
}
