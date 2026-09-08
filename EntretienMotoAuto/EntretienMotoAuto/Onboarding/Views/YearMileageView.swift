import SwiftUI

struct YearMileageView: View {
    @Binding var year: Int
    @Binding var mileage: Int

    @State private var mileageText: String = ""
    private let currentYear = Calendar.current.component(.year, from: .now)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: AppTheme.spacingLG) {
                // Speedometer Icon
                HStack {
                    Spacer()
                    ZStack {
                        Circle()
                            .fill(Color._appAccent.opacity(0.12))
                            .frame(width: 120, height: 120)
                        Circle()
                            .strokeBorder(Color._appAccent, lineWidth: 4)
                            .frame(width: 120, height: 120)
                        Image(systemName: "gauge.open.with.lines.needle.33percent")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 64, height: 64)
                            .foregroundStyle(Color._appAccent)
                    }
                    Spacer()
                }
                .padding(.top, AppTheme.spacingMD)

                VStack(alignment: .leading, spacing: AppTheme.spacingXS) {
                    Text("Année & Kilométrage")
                        .font(.appTitle2)
                        .foregroundStyle(Color.primary)
                    Text("Ces informations aident à calculer les intervalles d'entretien.")
                        .font(.appSubheadline)
                        .foregroundStyle(Color.secondary)
                }

                // Year Stepper
                VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                    Label("Année de mise en circulation", systemImage: "calendar")
                        .font(.appFootnote)
                        .foregroundStyle(Color._appAccent)
                        .textCase(.uppercase)

                    HStack {
                        Text("\(year)")
                            .font(.appTitle2)
                            .foregroundStyle(Color.primary)
                            .frame(maxWidth: .infinity, alignment: .leading)

                        Stepper("", value: $year, in: 1960...currentYear)
                            .labelsHidden()
                    }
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

                // Mileage Field
                VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                    Label("Saisir le nombre de kilomètres parcourus", systemImage: "speedometer")
                        .font(.appFootnote)
                        .foregroundStyle(Color._appAccent)
                        .textCase(.uppercase)

                    TextField("ex: 1000 km", text: $mileageText)
                        .textFieldStyle(AppTextFieldStyle())
                        .keyboardType(.numberPad)
                        .onChange(of: mileageText) { _, newValue in
                            let digits = newValue.filter(\.isNumber)
                            mileageText = digits
                            mileage = Int(digits) ?? 0
                        }

                    if mileage > 0 {
                        Text("\(mileage) km")
                            .font(.appCaption)
                            .foregroundStyle(Color._appAccent)
                    }
                }
            }
            .padding(.horizontal, AppTheme.spacingMD)
            .padding(.bottom, AppTheme.spacingXL)
        }
        .onAppear {
            mileageText = mileage > 0 ? "\(mileage)" : ""
        }
    }
}

#Preview {
    @Previewable @State var year = 2022
    @Previewable @State var mileage = 12500
    ZStack {
        Color.appBackground.ignoresSafeArea()
        YearMileageView(year: $year, mileage: $mileage)
    }
}

