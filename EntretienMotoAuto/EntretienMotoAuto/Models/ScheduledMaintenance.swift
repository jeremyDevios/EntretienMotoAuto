import Foundation
import SwiftData

@Model
final class ScheduledMaintenance {
    var id: UUID
    var templateIDRaw: String?
    var customTitle: String?
    var intervalKm: Int?
    var intervalMonths: Int?
    var lastDoneDate: Date?
    var lastDoneMileage: Int?
    var notificationsEnabled: Bool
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
        return customTitle ?? "Entretien planifié"
    }

    var iconName: String {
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

    /// Returns a wear percentage between 0.0 and 1.0+ (overdue = > 1.0)
    func wearPercentage(currentMileage: Int, currentDate: Date = .now) -> Double {
        var kmWear: Double = 0
        var timeWear: Double = 0

        let baseMileage = lastDoneMileage ?? 0
        let baseDate = lastDoneDate ?? createdAt

        if let intervalKm = intervalKm, intervalKm > 0 {
            let kmSince = currentMileage - baseMileage
            kmWear = Double(kmSince) / Double(intervalKm)
        }

        if let intervalMonths = intervalMonths, intervalMonths > 0 {
            let calendar = Calendar.current
            let monthsSince = calendar.dateComponents([.month], from: baseDate, to: currentDate).month ?? 0
            timeWear = Double(monthsSince) / Double(intervalMonths)
        }

        return max(kmWear, timeWear)
    }

    func isOverdue(currentMileage: Int, currentDate: Date = .now) -> Bool {
        wearPercentage(currentMileage: currentMileage, currentDate: currentDate) >= 1.0
    }

    func nextDueDate(from currentDate: Date = .now) -> Date? {
        guard let intervalMonths = intervalMonths else { return nil }
        let baseDate = lastDoneDate ?? createdAt
        return Calendar.current.date(byAdding: .month, value: intervalMonths, to: baseDate)
    }

    func nextDueMileage(currentMileage: Int) -> Int? {
        guard let intervalKm = intervalKm else { return nil }
        let baseMileage = lastDoneMileage ?? 0
        return baseMileage + intervalKm
    }

    init(
        id: UUID = UUID(),
        templateID: MaintenanceTemplateID? = nil,
        customTitle: String? = nil,
        intervalKm: Int? = nil,
        intervalMonths: Int? = nil,
        lastDoneDate: Date? = nil,
        lastDoneMileage: Int? = nil,
        notificationsEnabled: Bool = true,
        vehicle: Vehicle? = nil
    ) {
        self.id = id
        self.templateIDRaw = templateID?.rawValue
        self.customTitle = customTitle
        self.intervalKm = intervalKm
        self.intervalMonths = intervalMonths
        self.lastDoneDate = lastDoneDate
        self.lastDoneMileage = lastDoneMileage
        self.notificationsEnabled = notificationsEnabled
        self.createdAt = Date()
        self.vehicle = vehicle
    }
}
