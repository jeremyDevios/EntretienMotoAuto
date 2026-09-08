import SwiftUI
import SwiftData

struct AddEntryView: View {
    let vehicle: Vehicle

    @Environment(\.dismiss) private var dismiss
    @Environment(\.modelContext) private var modelContext
    @Environment(ToastManager.self) private var toastManager

    @State private var viewModel = AddEntryViewModel()
    @State private var step: Int = 0  // 0 = type picker, 1 = details form

    var body: some View {
        NavigationStack {
            Group {
                if step == 0 {
                    ScrollView {
                        VStack(alignment: .leading, spacing: AppTheme.spacingMD) {
                            Text("Type d'entretien")
                                .font(.appTitle3)
                                .foregroundStyle(Color.primary)
                                .padding(.horizontal, AppTheme.spacingMD)
                                .padding(.top, AppTheme.spacingMD)

                            // Repair toggle
                            HStack {
                                Text("Entretien")
                                    .font(.appSubheadline)
                                    .foregroundStyle(!viewModel.isRepair ? Color._appAccent : Color.secondary)

                                Toggle("", isOn: $viewModel.isRepair)
                                    .labelsHidden()
                                    .tint(Color._appAccent)

                                Text("Réparation")
                                    .font(.appSubheadline)
                                    .foregroundStyle(viewModel.isRepair ? Color._appAccent : Color.secondary)
                            }
                            .padding(.horizontal, AppTheme.spacingMD)

                            MaintenanceTypePickerView(
                                selectedID: $viewModel.selectedTemplateID,
                                vehicleType: vehicle.vehicleType
                            )

                            if viewModel.selectedTemplateID == nil {
                                VStack(alignment: .leading, spacing: AppTheme.spacingXS) {
                                    Text("Titre personnalisé")
                                        .font(.appFootnote)
                                        .foregroundStyle(Color.secondary)
                                        .textCase(.uppercase)
                                        .padding(.horizontal, AppTheme.spacingMD)

                                    TextField("Description de l'entretien", text: $viewModel.customTitle)
                                        .textFieldStyle(AppTextFieldStyle())
                                        .padding(.horizontal, AppTheme.spacingMD)
                                }
                            }
                        }
                        .padding(.bottom, AppTheme.spacingXL)
                    }
                } else {
                    // Details form
                    Form {
                        Section("Entretien") {
                            if let tid = viewModel.selectedTemplateID,
                               let template = MaintenanceTemplate.template(for: tid) {
                                HStack {
                                    Image(systemName: template.iconName)
                                        .foregroundStyle(Color._appAccentBright)
                                    Text(template.localizedName)
                                }
                            } else {
                                Text(viewModel.customTitle.isEmpty ? "Personnalisé" : viewModel.customTitle)
                            }
                        }

                        Section("Détails") {
                            DatePicker("Date", selection: $viewModel.date, displayedComponents: .date)
                                .environment(\.locale, Locale(identifier: "fr_FR"))

                            HStack {
                                Text("Kilométrage")
                                Spacer()
                                TextField("\(vehicle.currentMileage)", text: $viewModel.mileageText)
                                    .keyboardType(.numberPad)
                                    .multilineTextAlignment(.trailing)
                            }

                            HStack {
                                Text("Coût (€)")
                                Spacer()
                                TextField("0", text: $viewModel.costText)
                                    .keyboardType(.decimalPad)
                                    .multilineTextAlignment(.trailing)
                            }

                            TextField("Notes (optionnel)", text: $viewModel.notes, axis: .vertical)
                                .lineLimit(3, reservesSpace: true)
                        }

                        if viewModel.selectedTemplateID != nil {
                            Section {
                                Toggle("Mettre à jour le planning", isOn: $viewModel.updateScheduled)
                                    .tint(Color._appAccentBright)
                            }
                        }
                    }
                    .scrollContentBackground(.hidden)
                    .background(Color.appBackground)
                }
            }
            .background(Color.appBackground)
            .navigationTitle(step == 0 ? "Nouvel entretien" : "Détails")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button(step == 0 ? "Annuler" : "Retour") {
                        if step == 0 { dismiss() } else { step = 0 }
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    if step == 0 {
                        Button("Suivant") { step = 1 }
                            .bold()
                            .foregroundStyle(viewModel.isValid ? Color._appAccent : Color.secondary)
                            .disabled(!viewModel.isValid)
                    } else {
                        Button("Enregistrer") {
                            viewModel.save(vehicle: vehicle, context: modelContext)
                            HapticManager.shared.success()
                            toastManager.show(.success("Entretien enregistré"))
                            dismiss()
                        }
                        .bold()
                        .foregroundStyle(Color._appAccentBright)
                    }
                }
            }
        }
    }
}

#Preview {
    let config = ModelConfiguration(isStoredInMemoryOnly: true)
    let container = try! ModelContainer(for: Vehicle.self, MaintenanceEntry.self, ScheduledMaintenance.self, configurations: config)
    let vehicle = Vehicle(brand: "Yamaha", model: "MT-07", year: 2022, currentMileage: 12500, vehicleType: .naked)
    AddEntryView(vehicle: vehicle)
        .modelContainer(container)
        .environment(ToastManager.shared)
        .preferredColorScheme(.dark)
}