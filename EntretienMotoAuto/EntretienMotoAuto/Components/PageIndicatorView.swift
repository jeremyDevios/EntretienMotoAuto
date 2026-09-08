import SwiftUI

struct PageIndicatorView: View {
    let total: Int
    let current: Int

    var body: some View {
        HStack(spacing: 6) {
            ForEach(0..<total, id: \.self) { index in
                Capsule()
                    .fill(index == current ? Color._appAccentBright : Color.appSurfaceSecondary)
                    .frame(width: index == current ? 28 : 8, height: 8)
                    .animation(AppTheme.animationFast, value: current)
            }
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        PageIndicatorView(total: 4, current: 0)
        PageIndicatorView(total: 4, current: 2)
        PageIndicatorView(total: 4, current: 3)
    }
    .padding()
    .background(Color.appBackground)
}
