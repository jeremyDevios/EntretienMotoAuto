import SwiftUI

// MARK: - Primary Button Style

struct PrimaryButtonStyle: ButtonStyle {
    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.appHeadline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                Group {
                    if isEnabled {
                        RoundedRectangle(cornerRadius: AppTheme.cornerRadiusButton)
                            .fill(Color.accentGradient)
                    } else {
                        RoundedRectangle(cornerRadius: AppTheme.cornerRadiusButton)
                            .fill(Color.appSurfaceSecondary)
                    }
                }
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .opacity(isEnabled ? 1.0 : 0.5)
            .animation(AppTheme.animationFast, value: configuration.isPressed)
    }
}

// MARK: - Secondary Button Style

struct SecondaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.appHeadline)
            .foregroundStyle(Color._appAccentBright)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 16)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusButton)
                    .stroke(Color._appAccent, lineWidth: 1.5)
            )
            .scaleEffect(configuration.isPressed ? 0.95 : 1.0)
            .animation(AppTheme.animationFast, value: configuration.isPressed)
    }
}

#Preview {
    VStack(spacing: 16) {
        Button("Bouton Principal") {}
            .buttonStyle(PrimaryButtonStyle())
        Button("Bouton Secondaire") {}
            .buttonStyle(SecondaryButtonStyle())
        Button("Désactivé") {}
            .buttonStyle(PrimaryButtonStyle())
            .disabled(true)
    }
    .padding()
    .background(Color.appBackground)
}
