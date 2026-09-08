import SwiftUI

struct VehicleTypeSelectionView: View {
    @Binding var selectedType: VehicleType
    @State private var currentIndex: Int = 0

    private let types = VehicleType.allCases

    init(selectedType: Binding<VehicleType>) {
        self._selectedType = selectedType
        let idx = VehicleType.allCases.firstIndex(of: selectedType.wrappedValue) ?? 0
        self._currentIndex = State(initialValue: idx)
    }

    var body: some View {
        VStack(spacing: 0) {
            // Subtitle / hint
            VStack(spacing: AppTheme.spacingXS) {
                Text("Votre \(selectedType.displayName)")
                    .font(.appHeadline)
                    .foregroundStyle(Color._appAccent)
                Text("Selectionner le type de moto parmis la liste suivante:")
                    .font(.appSubheadline)
                    .foregroundStyle(Color.secondary)
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, AppTheme.spacingXL)
            .padding(.top, AppTheme.spacingMD)
            .padding(.bottom, AppTheme.spacingLG)

            // Carousel
            ZStack(alignment: .center) {
                TabView(selection: $currentIndex) {
                    ForEach(Array(types.enumerated()), id: \.offset) { index, type in
                        VStack(spacing: AppTheme.spacingSM) {
                            Image(type.imageName)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 200)
                                .padding(.horizontal, 20)

                            Text(type.displayName)
                                .font(.appTitle1)
                                .foregroundStyle(Color.primary)
                        }
                        .tag(index)
                        .padding(.horizontal, 60)
                    }
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .frame(height: 280)
                .animation(AppTheme.animationDefault, value: currentIndex)

                // Navigation arrows
                HStack {
                    Button {
                        guard currentIndex > 0 else { return }
                        HapticManager.shared.selection()
                        withAnimation(AppTheme.animationDefault) { currentIndex -= 1 }
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(currentIndex > 0 ? Color._appAccent : Color._appSurfaceSecondary))
                    }

                    Spacer()

                    Button {
                        guard currentIndex < types.count - 1 else { return }
                        HapticManager.shared.selection()
                        withAnimation(AppTheme.animationDefault) { currentIndex += 1 }
                    } label: {
                        Image(systemName: "chevron.right")
                            .font(.system(size: 18, weight: .bold))
                            .foregroundStyle(.white)
                            .frame(width: 40, height: 40)
                            .background(Circle().fill(currentIndex < types.count - 1 ? Color._appAccent : Color._appSurfaceSecondary))
                    }
                }
                .padding(.horizontal, AppTheme.spacingMD)
            }

            // Dot indicators
            HStack(spacing: 6) {
                ForEach(0..<types.count, id: \.self) { i in
                    Circle()
                        .fill(i == currentIndex ? Color._appAccent : Color._appSurfaceSecondary)
                        .frame(width: i == currentIndex ? 8 : 5, height: i == currentIndex ? 8 : 5)
                        .animation(AppTheme.animationFast, value: currentIndex)
                }
            }
            .padding(.top, AppTheme.spacingSM)

            Spacer()
        }
        .onChange(of: currentIndex) { _, newIndex in
            selectedType = types[newIndex]
        }
        .onChange(of: selectedType) { _, newType in
            if let idx = types.firstIndex(of: newType), idx != currentIndex {
                currentIndex = idx
            }
        }
    }
}

#Preview {
    @Previewable @State var selected: VehicleType = .sportbike
    ZStack {
        Color.appBackground.ignoresSafeArea()
        VehicleTypeSelectionView(selectedType: $selected)
    }
}

