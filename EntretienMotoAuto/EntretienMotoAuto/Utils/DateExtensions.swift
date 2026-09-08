import Foundation

// MARK: - Date Extensions

extension Date {

    /// e.g. "Il y a 3 jours", "Aujourd'hui", "Il y a 2 mois"
    var humanReadableRelative: String {
        let calendar = Calendar.current
        let now = Date()
        let components = calendar.dateComponents([.day, .month, .year], from: self, to: now)

        if let days = components.day, let months = components.month, let years = components.year {
            if years > 0 {
                return "Il y a \(years) an\(years > 1 ? "s" : "")"
            } else if months > 0 {
                return "Il y a \(months) mois"
            } else if days > 1 {
                return "Il y a \(days) jours"
            } else if days == 1 {
                return "Hier"
            } else {
                return "Aujourd'hui"
            }
        }
        return shortFormatted
    }

    /// e.g. "15 jan. 2024"
    var shortFormatted: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        formatter.locale = Locale(identifier: "fr_FR")
        return formatter.string(from: self)
    }

    /// e.g. "Janvier 2024"
    var monthYear: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMMM yyyy"
        formatter.locale = Locale(identifier: "fr_FR")
        return formatter.string(from: self).capitalized
    }

    /// e.g. "jan. 2024"
    var shortMonthYear: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        formatter.locale = Locale(identifier: "fr_FR")
        return formatter.string(from: self)
    }
}
