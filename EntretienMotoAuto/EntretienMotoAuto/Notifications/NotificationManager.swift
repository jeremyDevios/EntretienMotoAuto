import UserNotifications
import Foundation

final class NotificationManager {

    static let shared = NotificationManager()
    private init() {}

    // MARK: - Authorization

    @discardableResult
    func requestAuthorization() async -> Bool {
        do {
            let granted = try await UNUserNotificationCenter.current()
                .requestAuthorization(options: [.alert, .badge, .sound])
            return granted
        } catch {
            return false
        }
    }

    // MARK: - Schedule

    func scheduleNotification(for item: ScheduledMaintenance, vehicle: Vehicle) {
        guard item.notificationsEnabled, let nextDate = item.nextDueDate() else { return }

        let content = UNMutableNotificationContent()
        content.title = "Entretien à prévoir"
        content.body = "\(vehicle.displayName) : \(item.displayTitle) est dû."
        content.sound = .default
        content.badge = 1

        var components = Calendar.current.dateComponents([.year, .month, .day, .hour], from: nextDate)
        components.hour = 9
        components.minute = 0

        let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
        let request = UNNotificationRequest(identifier: notificationID(for: item), content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request) { error in
            if let error { print("Notification error: \(error)") }
        }
    }

    func cancelNotification(for item: ScheduledMaintenance) {
        UNUserNotificationCenter.current().removePendingNotificationRequests(
            withIdentifiers: [notificationID(for: item)]
        )
    }

    func rescheduleAll(for vehicle: Vehicle, items: [ScheduledMaintenance]) {
        for item in items {
            cancelNotification(for: item)
            if item.notificationsEnabled {
                scheduleNotification(for: item, vehicle: vehicle)
            }
        }
    }

    // MARK: - Private

    private func notificationID(for item: ScheduledMaintenance) -> String {
        "maintenance-\(item.id.uuidString)"
    }
}
