import Foundation

// MARK: - MaintenanceCategory

enum MaintenanceCategory: String, CaseIterable, Identifiable {
    case engine
    case transmission
    case brakes
    case tires
    case electrical
    case general

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .engine:       return "Moteur"
        case .transmission: return "Transmission"
        case .brakes:       return "Freins"
        case .tires:        return "Pneus"
        case .electrical:   return "Électrique"
        case .general:      return "Général"
        }
    }

    var systemImageName: String {
        switch self {
        case .engine:       return "gear"
        case .transmission: return "link"
        case .brakes:       return "circle.circle"
        case .tires:        return "circle.dotted"
        case .electrical:   return "bolt"
        case .general:      return "wrench"
        }
    }
}

// MARK: - MaintenanceTemplateID

enum MaintenanceTemplateID: String, CaseIterable, Identifiable, Codable {
    case oilChange
    case chainLube
    case chainTension
    case tireCheck
    case airFilter
    case sparkPlug
    case brakeFluid
    case brakePads
    case coolantCheck
    case valveCheck
    case tireReplacement
    case generalInspection
    case custom

    var id: String { rawValue }
}

// MARK: - MaintenanceTemplate

struct MaintenanceTemplate: Identifiable {
    let id: MaintenanceTemplateID
    let localizedName: String
    let iconName: String
    let defaultIntervalKm: Int?
    let defaultIntervalMonths: Int?
    let category: MaintenanceCategory

    static let all: [MaintenanceTemplate] = [
        MaintenanceTemplate(
            id: .oilChange,
            localizedName: "Vidange huile moteur",
            iconName: "drop.fill",
            defaultIntervalKm: 5000,
            defaultIntervalMonths: 6,
            category: .engine
        ),
        MaintenanceTemplate(
            id: .chainLube,
            localizedName: "Lubrification chaîne",
            iconName: "link",
            defaultIntervalKm: 500,
            defaultIntervalMonths: nil,
            category: .transmission
        ),
        MaintenanceTemplate(
            id: .chainTension,
            localizedName: "Tension de chaîne",
            iconName: "link.badge.plus",
            defaultIntervalKm: 1000,
            defaultIntervalMonths: nil,
            category: .transmission
        ),
        MaintenanceTemplate(
            id: .tireCheck,
            localizedName: "Contrôle pression pneus",
            iconName: "circle.dotted",
            defaultIntervalKm: 1000,
            defaultIntervalMonths: 1,
            category: .tires
        ),
        MaintenanceTemplate(
            id: .airFilter,
            localizedName: "Filtre à air",
            iconName: "wind",
            defaultIntervalKm: 10000,
            defaultIntervalMonths: 12,
            category: .engine
        ),
        MaintenanceTemplate(
            id: .sparkPlug,
            localizedName: "Bougies d'allumage",
            iconName: "bolt.fill",
            defaultIntervalKm: 10000,
            defaultIntervalMonths: 24,
            category: .engine
        ),
        MaintenanceTemplate(
            id: .brakeFluid,
            localizedName: "Liquide de frein",
            iconName: "drop.circle.fill",
            defaultIntervalKm: nil,
            defaultIntervalMonths: 24,
            category: .brakes
        ),
        MaintenanceTemplate(
            id: .brakePads,
            localizedName: "Plaquettes de frein",
            iconName: "circle.circle.fill",
            defaultIntervalKm: 20000,
            defaultIntervalMonths: nil,
            category: .brakes
        ),
        MaintenanceTemplate(
            id: .coolantCheck,
            localizedName: "Niveau liquide refroidissement",
            iconName: "thermometer.medium",
            defaultIntervalKm: 5000,
            defaultIntervalMonths: 6,
            category: .engine
        ),
        MaintenanceTemplate(
            id: .valveCheck,
            localizedName: "Réglage soupapes",
            iconName: "dial.low",
            defaultIntervalKm: 20000,
            defaultIntervalMonths: 24,
            category: .engine
        ),
        MaintenanceTemplate(
            id: .tireReplacement,
            localizedName: "Remplacement pneus",
            iconName: "circle.dotted.and.circle",
            defaultIntervalKm: 15000,
            defaultIntervalMonths: 36,
            category: .tires
        ),
        MaintenanceTemplate(
            id: .generalInspection,
            localizedName: "Inspection générale",
            iconName: "checklist",
            defaultIntervalKm: 10000,
            defaultIntervalMonths: 12,
            category: .general
        ),
        MaintenanceTemplate(
            id: .custom,
            localizedName: "Personnalisé",
            iconName: "wrench.and.screwdriver",
            defaultIntervalKm: nil,
            defaultIntervalMonths: nil,
            category: .general
        )
    ]

    static func template(for id: MaintenanceTemplateID) -> MaintenanceTemplate? {
        all.first { $0.id == id }
    }
}
