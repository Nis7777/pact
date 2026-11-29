import SwiftUI

/// The signature moment (docs/DESIGN_LANGUAGE.md): both of you finished every habit today. Both characters cheer,
/// confetti falls, coral (the colour for wins) carries the title. One tap closes it.
struct DaySealedView: View {
    @Environment(AppModel.self) private var model
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    var day: Int
    var onDone: () -> Void
    @State private var appeared = false

    var body: some View {
        ZStack {
            AppBackground()
            if !reduceMotion { ConfettiView().ignoresSafeArea() }
            VStack(spacing: 0) {
                HStack {
                    Spacer()
                    CloseButton(action: onDone)
                }
                .padding(.horizontal, 8)
                .padding(.top, 8)

                Spacer(minLength: 12)

                VStack(spacing: 8) {
                    SmallLabel(text: "Day \(day)")
                    Text("Day sealed")
                        .font(.app(40, .heavy))
                        .foregroundStyle(Color.highlight)
                        .accessibilityAddTraits(.isHeader)
                    Text("\(model.nameA) and \(model.nameB) both did every habit today.")
                        .font(.app(17, .medium))
                        .foregroundStyle(Color.textSecondary)
                        .multilineTextAlignment(.center)
                        .fixedSize(horizontal: false, vertical: true)
                        .padding(.horizontal, 32)
                }
                .scaleEffect(appeared || reduceMotion ? 1 : 0.9)
                .opacity(appeared || reduceMotion ? 1 : 0)

                CoupleScene(left: model.sceneA, right: model.sceneB, leftPose: .cheer, rightPose: .cheer,
                            crop: 0.62, alive: !reduceMotion)
                    .frame(height: 260)
                    .padding(.top, 18)
                    .accessibilityHidden(true)

                if model.state.streak > 0 {
                    HStack(spacing: 8) {
                        LivingFlame(size: 20, lit: true)
                        Text(model.state.streak == 1 ? "1 day together" : "\(model.state.streak) days in a row, together")
                            .font(.app(16, .semibold))
                            .foregroundStyle(Color.textPrimary)
                    }
                    .padding(.horizontal, 16)
                    .frame(height: 44)
                    .background(Capsule().fill(Color.white.opacity(0.8)))
                    .padding(.top, 14)
                    .accessibilityElement(children: .combine)
                }

                Spacer(minLength: 12)

                PrimaryButton("See you tomorrow", action: onDone)
                    .padding(.horizontal, Metrics.side)
                    .padding(.bottom, 16)
            }
        }
        .onAppear {
            withAnimation(.spring(response: 0.5, dampingFraction: 0.7)) { appeared = true }
        }
    }
}
