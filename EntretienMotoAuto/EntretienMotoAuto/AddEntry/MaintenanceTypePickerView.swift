import SwiftUI

struct MaintenanceTypePickerView: View {
    @Binding var selectedID: MaintenanceTemplateID?
    let vehicleType: VehicleType

    @State private var selectedCategory: MaintenanceCategory? = nil

    private var filteredTemplates: [MaintenanceTemplate] {
        let all = MaintenanceTemplate.all.filter { $0.id != .custom }
        if let cat = selectedCategory {
            return all.filter { $0.category == cat }
        }
        return all
    }

    private let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]

    var body: some View {
        VStack(alignment: .leading, spacing: AppTheme.spacingMD) {
            // Category filter chips
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: AppTheme.spacingXS) {
                    // All
                    Button("Tout") {
                        HapticManager.shared.selection()
                        selectedCategory = nil
                    }
                    .font(.appCaption)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 6)
                    .background(Capsule().fill(selectedCategory == nil ? Color._appAccent : Color.appSurfaceSecondary))
                    .foregroundStyle(Color.primary)

                    ForEach(MaintenanceCategory.allCases) { cat in
                        Button(cat.displayName) {
                            HapticManager.shared.selection()
                            selectedCategory = selectedCategory == cat ? nil : cat
                        }
                        .font(.appCaption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Capsule().fill(selectedCategory == cat ? Color._appAccent : Color.appSurfaceSecondary))
                        .foregroundStyle(Color.primary)
                    }
                }
                .padding(.horizontal, AppTheme.spacingMD)
            }

            // Templates grid
            LazyVGrid(columns: columns, spacing: AppTheme.spacingSM) {
                ForEach(filteredTemplates) { template in
                    Button {
                        HapticManager.shared.selection()
                        selectedID = selectedID == template.id ? nil : template.id
                    } label: {
                        VStack(spacing: 6) {
                            Image(systemName: template.iconName)
                                .font(.system(size: 22))
                                .foregroundStyle(selectedID == template.id ? Color._appAccentBright : Color.secondary)
                            Text(template.localizedName)
                                .font(.appCaption2)
                                .foregroundStyle(selectedID == template.id ? Color.primary : Color.secondary)
                                .multilineTextAlignment(.center)
                                .lineLimit(2)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, AppTheme.spacingSM + 4)
                        .background(
                            RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                .fill(selectedID == template.id ? Color._appAccent.opacity(0.25) : Color.appSurface)
                                .overlay(
                                    RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                        .stroke(selectedID == template.id ? Color._appAccentBright : Color.clear, lineWidth: 1.5)
                                )
                        )
                    }
                    .buttonStyle(.plain)
                }

                // Custom option
                Button {
                    HapticManager.shared.selection()
                    selectedID = nil
                } label: {
                    VStack(spacing: 6) {
                        Image(systemName: "wrench.and.screwdriver")
                            .font(.system(size: 22))
                            .foregroundStyle(selectedID == nil ? Color._appAccentBright : Color.secondary)
                        Text("Personnalisé")
                            .font(.appCaption2)
                            .foregroundStyle(selectedID == nil ? Color.primary : Color.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, AppTheme.spacingSM + 4)
                    .background(
                        RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                            .fill(selectedID == nil ? Color._appAccent.opacity(0.25) : Color.appSurface)
                            .overlay(
                                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusSmall)
                                    .stroke(selectedID == nil ? Color._appAccentBright : Color.clear, lineWidth: 1.5)
                            )
                    )
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, AppTheme.spacingMD)
        }
    }
}

#Preview {
    @Previewable @State var selectedID: MaintenanceTemplateID? = .oilChange
    MaintenanceTypePickerView(selectedID: $selectedID, vehicleType: .naked)
        .background(Color.appBackground)
        .preferredColorScheme(.dark)
}
