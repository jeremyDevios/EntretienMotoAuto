import SwiftUI
import SwiftData

// MARK: - VehicleType Enum

enum VehicleType: String, Codable, CaseIterable, Identifiable {
    case roadster
    case sportbike
    case adventure
    case cruiser
    case scooter
    case naked
    case enduro
    case cafeRacer
    case custom
    case touring
    case supermoto
    case chopper

    var id: String { rawValue }

    var displayName: String {
        switch self {
        case .roadster:   return "Roadster"
        case .sportbike:  return "Sportbike"
        case .adventure:  return "Adventure"
        case .cruiser:    return "Cruiser"
        case .scooter:    return "Scooter"
        case .naked:      return "Naked"
        case .enduro:     return "Enduro"
        case .cafeRacer:   return "Café Racer"
        case .custom:     return "Custom"
        case .touring:    return "Touring"
        case .supermoto:  return "Supermoto"
        case .chopper:    return "Chopper"
        }
    }

    var emoji: String {
        switch self {
        case .roadster:   return "🏍️"
        case .sportbike:  return "🏎️"
        case .adventure:  return "🌍"
        case .cruiser:    return "🛣️"
        case .scooter:    return "🛵"
        case .naked:      return "⚡"
        case .enduro:     return "🏔️"
        case .cafeRacer:   return "☕"
        case .custom:     return "🔧"
        case .touring:    return "🗺️"
        case .supermoto:  return "🏁"
        case .chopper:    return "🔥"
        }
    }

    var systemImageName: String {
        switch self {
        case .roadster:   return "motorcycle"
        case .sportbike:  return "flag.checkered"
        case .adventure:  return "globe.europe.africa"
        case .cruiser:    return "road.lanes"
        case .scooter:    return "scooter"
        case .naked:      return "bolt"
        case .enduro:     return "mountain.2"
        case .cafeRacer:   return "cup.and.saucer"
        case .custom:     return "wrench.and.screwdriver"
        case .touring:    return "map"
        case .supermoto:  return "checkmark.seal"
        case .chopper:    return "flame"
        }
    }

    var imageName: String {
        switch self {
        case .roadster:   return "bike_superbike"
        case .sportbike:  return "bike_sportive"
        case .adventure:  return "bike_trail"
        case .cruiser:    return "bike_custom"
        case .scooter:    return "bike_gp"
        case .naked:      return "bike_superbike"
        case .enduro:     return "bike_enduro"
        case .cafeRacer:  return "bike_concept"
        case .custom:     return "bike_custom"
        case .touring:    return "bike_routiere"
        case .supermoto:  return "bike_supermotard"
        case .chopper:    return "bike_custom"
        }
    }

    var defaultTemplateIDs: [MaintenanceTemplateID] {
        switch self {
        case .scooter:
            return [.oilChange, .tireCheck, .brakeFluid, .brakePads, .airFilter, .generalInspection]
        case .cafeRacer:
            return [.oilChange, .tireCheck, .brakeFluid, .brakePads, .sparkPlug, .generalInspection]
        case .enduro:
            return [.oilChange, .chainLube, .chainTension, .tireCheck, .airFilter, .sparkPlug, .brakeFluid, .brakePads, .generalInspection]
        default:
            return [.oilChange, .chainLube, .chainTension, .tireCheck, .airFilter, .sparkPlug, .brakeFluid, .brakePads, .coolantCheck, .valveCheck, .generalInspection]
        }
    }
}

// MARK: - Vehicle Model

@Model
final class Vehicle {
    var id: UUID
    var name: String
    var brand: String
    var model: String
    var year: Int
    var currentMileage: Int
    var vehicleTypeRaw: String
    var createdAt: Date
    var accentColorHex: String

    @Relationship(deleteRule: .cascade)
    var maintenanceEntries: [MaintenanceEntry] = []

    @Relationship(deleteRule: .cascade)
    var scheduledMaintenances: [ScheduledMaintenance] = []

    var vehicleType: VehicleType {
        get { VehicleType(rawValue: vehicleTypeRaw) ?? .roadster }
        set { vehicleTypeRaw = newValue.rawValue }
    }

    var displayName: String {
        name.isEmpty ? "\(brand) \(model)" : name
    }

    init(
        id: UUID = UUID(),
        name: String = "",
        brand: String,
        model: String,
        year: Int,
        currentMileage: Int,
        vehicleType: VehicleType = .roadster,
        accentColorHex: String = "#F5A623"
    ) {
        self.id = id
        self.name = name
        self.brand = brand
        self.model = model
        self.year = year
        self.currentMileage = currentMileage
        self.vehicleTypeRaw = vehicleType.rawValue
        self.createdAt = Date()
        self.accentColorHex = accentColorHex
    }
}
