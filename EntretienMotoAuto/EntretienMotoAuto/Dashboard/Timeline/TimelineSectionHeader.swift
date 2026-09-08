import SwiftUI

struct TimelineSectionHeader: View {
    let title: String

    var body: some View {
        HStack {
            Text(title)
                .font(.appSubheadline)
                .foregroundStyle(Color.secondary)
                .textCase(.uppercase)
            Spacer()
        }
        .padding(.horizontal, AppTheme.spacingMD)
        .padding(.top, AppTheme.spacingSM)
    }
}

#Preview {
    VStack(spacing: 0) {
        TimelineSectionHeader(title: "Janvier 2024")
        TimelineSectionHeader(title: "Décembre 2023")
    }
    .background(Color.appBackground)
    .preferredColorScheme(.dark)
}
