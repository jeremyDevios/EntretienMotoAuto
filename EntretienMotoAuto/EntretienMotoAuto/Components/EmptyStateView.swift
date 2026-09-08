import SwiftUI

struct EmptyStateView: View {
    let icon: String
    let title: String
    let message: String
    var ctaLabel: String? = nil
    var ctaAction: (() -> Void)? = nil

    @State private var floating = false

    var body: some View {
        VStack(spacing: AppTheme.spacingLG) {
            Image(systemName: icon)
                .font(.system(size: 56, weight: .thin))
                .foregroundStyle(Color._appAccent.opacity(0.6))
                .offset(y: floating ? -6 : 0)
                .animation(
                    Animation.easeInOut(duration: 1.8).repeatForever(autoreverses: true),
                    value: floating
                )

            VStack(spacing: AppTheme.spacingSM) {
                Text(title)
                    .font(.appTitle3)
                    .foregroundStyle(Color.primary)

                Text(message)
                    .font(.appBody)
                    .foregroundStyle(Color.secondary)
                    .multilineTextAlignment(.center)
            }

            if let label = ctaLabel, let action = ctaAction {
                Button(label, action: action)
                    .buttonStyle(PrimaryButtonStyle())
                    .frame(maxWidth: 200)
            }
        }
        .padding(AppTheme.spacingXL)
        .onAppear { floating = true }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        EmptyStateView(
            icon: "clock.arrow.circlepath",
            title: "Aucun historique",
            message: "Ajoutez votre premier entretien avec le bouton +.",
            ctaLabel: "Ajouter",
            ctaAction: {}
        )
    }
}
