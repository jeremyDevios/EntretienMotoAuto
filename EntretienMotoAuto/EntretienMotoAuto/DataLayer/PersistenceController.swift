import SwiftData
import Foundation

@MainActor
final class PersistenceController {

    static let shared = PersistenceController(inMemory: false)

    let container: ModelContainer

    init(inMemory: Bool = false) {
        let schema = Schema([
            Vehicle.self,
            MaintenanceEntry.self,
            ScheduledMaintenance.self
        ])
        let config: ModelConfiguration
        if inMemory {
            config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: true)
        } else {
            let url = FileManager.default
                .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
                .appendingPathComponent("EntretienMotoAuto.store")
            config = ModelConfiguration(schema: schema, url: url)
        }
        do {
            container = try ModelContainer(for: schema, configurations: [config])
        } catch {
            fatalError("Impossible de creer le ModelContainer: \(error)")
        }
    }

    // MARK: - Preview container (in-memory, pre-seeded)

    static let preview: PersistenceController = {
        let pc = PersistenceController(inMemory: true)
        let ctx = pc.container.mainContext

        let moto = Vehicle(
            name: "MT-07",
            brand: "Yamaha",
            model: "MT-07",
            year: 2022,
            currentMileage: 12_500,
            vehicleType: .naked,
            accentColorHex: "#7B5EA7"
        )
        ctx.insert(moto)

        for tid in [MaintenanceTemplateID.oilChange, .chainLube, .chainTension, .tireCheck, .brakePads] {
            if let t = MaintenanceTemplate.template(for: tid) {
                let item = ScheduledMaintenance(
                    templateID: tid,
                    intervalKm: t.defaultIntervalKm,
                    intervalMonths: t.defaultIntervalMonths,
                    vehicle: moto
                )
                ctx.insert(item)
            }
        }

        for (tid, km, cost) in [(MaintenanceTemplateID.oilChange, 10_000, 45.0), (.chainLube, 11_000, 8.0), (.tireCheck, 11_500, 0.0)] {
            let entry = MaintenanceEntry(mileageAtEntry: km, templateID: tid, cost: cost, vehicle: moto)
            ctx.insert(entry)
        }

        try? ctx.save()
        return pc
    }()
}
