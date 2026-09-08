import SwiftUI

struct VehicleTypeCardView: View {
    let type: VehicleType
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            VStack(spacing: AppTheme.spacingSM) {
                Image(type.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(height: 60)
                    .padding(.top, AppTheme.spacingSM)

                Text(type.displayName)
                    .font(.appCaption)
                    .foregroundStyle(Color.primary)
                    .multilineTextAlignment(.center)
                    .lineLimit(2)
                    .padding(.bottom, AppTheme.spacingSM)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, AppTheme.spacingSM)
            .background(
                RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                    .fill(Color.appSurface)
                    .overlay(
                        RoundedRectangle(cornerRadius: AppTheme.cornerRadiusCard)
                            .stroke(isSelected ? Color._appAccent : Color._appCardStroke, lineWidth: isSelected ? 2 : 1)
                    )
            )
            .shadow(color: isSelected ? Color._appAccent.opacity(0.25) : Color.black.opacity(0.04), radius: isSelected ? 8 : 2, x: 0, y: 2)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .topTrailing) {
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .foregroundStyle(Color._appAccent)
                    .font(.system(size: 18))
                    .padding(6)
                    .transition(.scale.combined(with: .opacity))
            }
        }
        .animation(AppTheme.animationFast, value: isSelected)
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        HStack(spacing: 16) {
            VehicleTypeCardView(type: .naked, isSelected: false, action: {})
            VehicleTypeCardView(type: .adventure, isSelected: true, action: {})
        }
        .padding()
    }
}

