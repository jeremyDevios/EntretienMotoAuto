import SwiftUI

struct CircularWearGaugeView: View {
    let value: Double  // 0.0 to 1.0+
    var size: CGFloat = 60
    var lineWidth: CGFloat = 6

    @State private var animatedValue: Double = 0

    private var clampedValue: Double { min(value, 1.0) }

    private var gaugeColor: Color {
        switch clampedValue {
        case ..<0.6:  return Color(hex: "#30C850")
        case ..<0.85: return Color(hex: "#F59600")
        default:       return Color(hex: "#FF3B3B")
        }
    }

    var body: some View {
        ZStack {
            // Track
            Circle()
                .stroke(Color.appSurfaceSecondary, lineWidth: lineWidth)

            // Progress arc
            Circle()
                .trim(from: 0, to: animatedValue)
                .stroke(gaugeColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .rotationEffect(.degrees(-90))
                .animation(AppTheme.animationDefault, value: animatedValue)

            // Percentage text
            Text("\(Int(clampedValue * 100))%")
                .font(.system(size: size * 0.22, weight: .semibold, design: .rounded))
                .foregroundStyle(Color.primary)
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(AppTheme.animationDefault.delay(0.15)) {
                animatedValue = clampedValue
            }
        }
        .onChange(of: value) { _, newValue in
            withAnimation(AppTheme.animationDefault) {
                animatedValue = min(newValue, 1.0)
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        HStack(spacing: 24) {
            CircularWearGaugeView(value: 0.3, size: 70)
            CircularWearGaugeView(value: 0.7, size: 70)
            CircularWearGaugeView(value: 1.1, size: 70)
        }
    }
}
