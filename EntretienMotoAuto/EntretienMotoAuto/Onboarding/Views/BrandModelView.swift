import SwiftUI

struct BrandModelView: View {
    @Binding var brand: String
    @Binding var modelName: String
    let vehicleType: VehicleType

    private let brandSuggestions = ["Yamaha", "Honda", "Kawasaki", "Suzuki", "BMW", "Ducati", "KTM", "Triumph", "Harley-Davidson", "Royal Enfield"]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.spacingLG) {
                VStack(alignment: .leading, spacing: AppTheme.spacingXS) {
                    Text("Votre \(vehicleType.displayName)")
                        .font(.appTitle2)
                        .foregroundStyle(Color.primary)
                    Text("Entrez la marque et le modèle.")
                        .font(.appSubheadline)
                        .foregroundStyle(Color.secondary)
                }

                // Brand field
                VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                    Label("Marque", systemImage: "person.2.fill")
                        .font(.appFootnote)
                        .foregroundStyle(Color._appAccent)
                        .textCase(.uppercase)

                    TextField("ex: Ducati", text: $brand)
                        .textFieldStyle(AppTextFieldStyle())

                    // Quick chips
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: AppTheme.spacingXS) {
                            ForEach(brandSuggestions, id: \.self) { suggestion in
                                Button(suggestion) {
                                    HapticManager.shared.selection()
                                    brand = suggestion
                                }
                                .font(.appCaption)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(
                                    Capsule()
                                        .fill(brand == suggestion ? Color._appAccent : Color._appSurfaceSecondary)
                                )
                                .foregroundStyle(brand == suggestion ? .white : Color.primary)
                            }
                        }
                    }
                }

                // Model field
                VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                    Label("Modèle", systemImage: "motorcycle.fill")
                        .font(.appFootnote)
                        .foregroundStyle(Color._appAccent)
                        .textCase(.uppercase)

                    TextField("ex: DIAVEL", text: $modelName)
                        .textFieldStyle(AppTextFieldStyle())
                }
            }
            .padding(.horizontal, AppTheme.spacingMD)
            .padding(.top, AppTheme.spacingMD)
            .padding(.bottom, AppTheme.spacingXL)
        }
    }
}

#Preview {
    @Previewable @State var brand = "Ducati"
    @Previewable @State var model = ""
    ZStack {
        Color.appBackground.ignoresSafeArea()
        BrandModelView(brand: $brand, modelName: $model, vehicleType: .sportbike)
    }
}

struct AppTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .font(.appBody)
            .foregroundStyle(Color.primary)
            .padding(AppTheme.spacingMD)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusButton)
                    .fill(Color.appSurface)
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.cornerRadiusButton)
                            .stroke(Color._appCardStroke, lineWidth: 1)
                    )
            )
    }
}

