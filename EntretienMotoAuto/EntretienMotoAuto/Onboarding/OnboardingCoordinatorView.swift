import SwiftUI
import SwiftData

struct OnboardingCoordinatorView: View {
    let onComplete: () -> Void

    @State private var viewModel = OnboardingViewModel()
    @State private var currentStep: Int = 0
    @Environment(\.modelContext) private var modelContext

    private let totalSteps = 4

    // CTA label depends on step
    private var ctaLabel: String {
        switch currentStep {
        case 0: return "Nouvelle Moto"
        case totalSteps - 1: return "Valider"
        default: return "Valider"
        }
    }

    var body: some View {
        ZStack {
            Color.appBackground.ignoresSafeArea()

            VStack(spacing: 0) {
                // Navigation header
                if currentStep > 0 {
                    HStack {
                        Button {
                            HapticManager.shared.selection()
                            withAnimation(AppTheme.animationDefault) { currentStep -= 1 }
                        } label: {
                            HStack(spacing: 6) {
                                Image(systemName: "chevron.left")
                                    .font(.system(size: 14, weight: .semibold))
                                Text("Retour")
                                    .font(.appCallout)
                            }
                            .foregroundStyle(Color._appAccent)
                        }

                        Spacer()

                        Text("Mon garage")
                            .font(.appHeadline)
                            .foregroundStyle(Color.primary)

                        Spacer()

                        // invisible spacer to center title
                        HStack(spacing: 6) {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 14, weight: .semibold))
                            Text("Retour")
                                .font(.appCallout)
                        }
                        .opacity(0)
                    }
                    .padding(.horizontal, AppTheme.spacingMD)
                    .padding(.top, AppTheme.spacingMD)
                    .padding(.bottom, AppTheme.spacingSM)
                } else {
                    // Step 0: app title bar
                    HStack {
                        Spacer()
                        Text("Mon garage")
                            .font(.appHeadline)
                            .foregroundStyle(Color.primary)
                        Spacer()
                    }
                    .padding(.horizontal, AppTheme.spacingMD)
                    .padding(.top, AppTheme.spacingMD)
                    .padding(.bottom, AppTheme.spacingSM)
                }

                // Step indicator (steps 1-3)
                if currentStep > 0 {
                    HStack(spacing: 6) {
                        ForEach(1..<totalSteps, id: \.self) { step in
                            Capsule()
                                .fill(step <= currentStep ? Color._appAccent : Color._appSurfaceSecondary)
                                .frame(height: 4)
                                .animation(AppTheme.animationFast, value: currentStep)
                        }
                    }
                    .padding(.horizontal, AppTheme.spacingMD)
                    .padding(.bottom, AppTheme.spacingSM)
                }

                // Step content
                TabView(selection: $currentStep) {
                    OnboardingWelcomeView()
                        .tag(0)
                    BrandModelView(
                        brand: $viewModel.brand,
                        modelName: $viewModel.modelName,
                        vehicleType: viewModel.selectedType
                    )
                    .tag(1)
                    VehicleTypeSelectionView(selectedType: $viewModel.selectedType)
                        .tag(2)
                    YearMileageView(year: $viewModel.year, mileage: $viewModel.mileage)
                        .tag(3)
                }
                .tabViewStyle(.page(indexDisplayMode: .never))
                .animation(AppTheme.animationDefault, value: currentStep)

                // Primary CTA
                Button(ctaLabel) {
                    HapticManager.shared.impact()
                    if currentStep == totalSteps - 1 {
                        viewModel.saveAndFinish(context: modelContext)
                        onComplete()
                    } else {
                        withAnimation(AppTheme.animationDefault) { currentStep += 1 }
                    }
                }
                .buttonStyle(PrimaryButtonStyle())
                .disabled(currentStep >= 1 && !viewModel.canAdvance)
                .padding(.horizontal, AppTheme.spacingMD)
                .padding(.bottom, AppTheme.spacingXL)
            }
        }
    }
}

#Preview {
    OnboardingCoordinatorView(onComplete: {})
        .modelContainer(PersistenceController.preview.container)
        .environment(UserDefaultsManager.shared)
        .environment(ToastManager.shared)
}

