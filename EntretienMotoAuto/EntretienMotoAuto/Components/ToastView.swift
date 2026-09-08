import SwiftUI
import Observation

// MARK: - Toast Type

enum ToastType {
    case success(String)
    case error(String)
    case info(String)

    var message: String {
        switch self {
        case .success(let msg), .error(let msg), .info(let msg):
            return msg
        }
    }

    var iconName: String {
        switch self {
        case .success: return "checkmark.circle.fill"
        case .error:   return "xmark.circle.fill"
        case .info:    return "info.circle.fill"
        }
    }

    var color: Color {
        switch self {
        case .success: return Color(hex: "#30C850")
        case .error:   return Color(hex: "#FF3B3B")
        case .info:    return Color._appAccentBright
        }
    }
}

// MARK: - Toast Manager

@Observable
final class ToastManager {
    static let shared = ToastManager()
    private init() {}

    var current: ToastType? = nil

    func show(_ toast: ToastType) {
        withAnimation(AppTheme.animationFast) {
            current = toast
        }
        Task {
            try? await Task.sleep(for: .seconds(2.5))
            withAnimation(AppTheme.animationFast) {
                current = nil
            }
        }
    }
}

// MARK: - Toast View

struct ToastView: View {
    @Environment(ToastManager.self) private var toastManager

    var body: some View {
        if let toast = toastManager.current {
            HStack(spacing: AppTheme.spacingSM) {
                Image(systemName: toast.iconName)
                    .foregroundStyle(toast.color)
                    .font(.system(size: 18, weight: .semibold))

                Text(toast.message)
                    .font(.appSubheadline)
                    .foregroundStyle(Color.primary)
            }
            .padding(.horizontal, AppTheme.spacingMD)
            .padding(.vertical, AppTheme.spacingSM + 4)
            .background(
                Capsule()
                    .fill(Color.appSurface)
                    .shadow(color: .black.opacity(0.3), radius: 12, x: 0, y: 4)
            )
            .transition(.move(edge: .top).combined(with: .opacity))
        }
    }
}

#Preview {
    let toast = ToastManager.shared
    ZStack {
        Color.appBackground.ignoresSafeArea()
        VStack {
            ToastView()
                .padding(.top, 60)
            Spacer()
            HStack(spacing: 12) {
                Button("Succès") { toast.show(.success("Entretien enregistré")) }
                    .buttonStyle(PrimaryButtonStyle())
                Button("Erreur") { toast.show(.error("Une erreur est survenue")) }
                    .buttonStyle(SecondaryButtonStyle())
            }
            .padding()
        }
    }
    .environment(toast)
}
