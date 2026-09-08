import SwiftUI

struct AnimatedCheckmarkView: View {
    var size: CGFloat = 80
    var lineWidth: CGFloat = 4
    var color: Color = Color._appAccentBright
    var animationDelay: Double = 0.3

    @State private var progress: CGFloat = 0

    var body: some View {
        Canvas { context, size in
            let center = CGPoint(x: size.width / 2, y: size.height / 2)
            let radius = (min(size.width, size.height) - lineWidth) / 2

            // Circle
            let circle = Path(ellipseIn: CGRect(
                x: center.x - radius,
                y: center.y - radius,
                width: radius * 2,
                height: radius * 2
            ))
            context.stroke(circle, with: .color(color.opacity(0.3)), lineWidth: lineWidth)

            // Checkmark path
            var checkmark = Path()
            let start = CGPoint(x: size.width * 0.27, y: size.height * 0.52)
            let mid   = CGPoint(x: size.width * 0.44, y: size.height * 0.67)
            let end   = CGPoint(x: size.width * 0.72, y: size.height * 0.37)
            checkmark.move(to: start)
            checkmark.addLine(to: mid)
            checkmark.addLine(to: end)

            let trimmed = checkmark.trimmedPath(from: 0, to: progress)
            context.stroke(trimmed, with: .color(color), style: StrokeStyle(
                lineWidth: lineWidth,
                lineCap: .round,
                lineJoin: .round
            ))
        }
        .frame(width: size, height: size)
        .onAppear {
            withAnimation(AppTheme.animationDefault.delay(animationDelay)) {
                progress = 1.0
            }
        }
    }
}

#Preview {
    ZStack {
        Color.appBackground.ignoresSafeArea()
        AnimatedCheckmarkView(size: 100)
    }
}
