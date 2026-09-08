import SwiftUI

struct OnboardingWelcomeView: View {
    @State private var animating = false

    private let features = [
        "Conserver les entretiens effectués",
        "Visualiser l'état des composants",
        "Programmer des alertes pour les entretiens à venir"
    ]

    var body: some View {
        VStack(spacing: 0) {
            Spacer()

            // Logo circle
            ZStack {
                Circle()
                    .fill(Color._appSurfaceSecondary)
                    .frame(width: 160, height: 160)

                Image(systemName: "motorcycle.fill")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 80, height: 80)
                    .foregroundStyle(Color._appAccent)
            }
            .scaleEffect(animating ? 1.0 : 0.7)
            .opacity(animating ? 1.0 : 0.0)
            .animation(AppTheme.animationSlow.delay(0.2), value: animating)

            Spacer().frame(height: AppTheme.spacingXL)

            VStack(spacing: AppTheme.spacingSM) {
                Text("Carnet d'entretien\nMoto")
                    .font(.appLargeTitle)
                    .foregroundStyle(Color.primary)
                    .multilineTextAlignment(.center)
                    .opacity(animating ? 1.0 : 0.0)
                    .offset(y: animating ? 0 : 20)
                    .animation(AppTheme.animationDefault.delay(0.4), value: animating)

                Spacer().frame(height: AppTheme.spacingMD)

                VStack(alignment: .leading, spacing: AppTheme.spacingSM) {
                    Text("Cette application va permettre de :")
                        .font(.appCallout)
                        .foregroundStyle(Color.secondary)

                    ForEach(features, id: \.self) { feature in
                        HStack(alignment: .top, spacing: AppTheme.spacingSM) {
                            Circle()
                                .fill(Color._appAccent)
                                .frame(width: 6, height: 6)
                                .padding(.top, 6)
                            Text(feature)
                                .font(.appCallout)
                                .foregroundStyle(Color.secondary)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .opacity(animating ? 1.0 : 0.0)
                .offset(y: animating ? 0 : 15)
                .animation(AppTheme.animationDefault.delay(0.55), value: animating)
            }

            Spacer()

            Text("Procédons à l'ajout de votre première moto.")
                .font(.appSubheadline)
                .foregroundStyle(Color.secondary)
                .multilineTextAlignment(.center)
                .opacity(animating ? 1.0 : 0.0)
                .animation(AppTheme.animationDefault.delay(0.7), value: animating)

            Spacer()
        }
        .padding(.horizontal, AppTheme.spacingXL)
        .onAppear { animating = true }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        OnboardingWelcomeView()
    }
}

