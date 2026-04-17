import SwiftUI

struct LessonCompleteView: View {
    let result: LessonResult
    @Environment(AppRouter.self) private var router
    @State private var animateStars: Bool = false
    @State private var animateScore: Bool = false

    var body: some View {
        ZStack {
            Color(hex: "#FFF8EE")
                .ignoresSafeArea()

            // Decorative stars background
            decorativeStars

            VStack(spacing: 32) {
                Spacer()

                // MARK: Trophy / Mascot
                ZStack {
                    Circle()
                        .fill(
                            LinearGradient(
                                colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .frame(width: 120, height: 120)
                        .shadow(color: Color(hex: "#F5A623").opacity(0.4), radius: 20, x: 0, y: 10)

                    Image(systemName: "star.fill")
                        .font(.system(size: 56))
                        .foregroundColor(.white)
                }
                .scaleEffect(animateScore ? 1.0 : 0.5)
                .opacity(animateScore ? 1 : 0)

                // MARK: Title
                VStack(spacing: 8) {
                    Text("AFER\u{00CE}N!")
                        .font(.system(size: 42, weight: .black))
                        .foregroundStyle(
                            LinearGradient(
                                colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                                startPoint: .topLeading,
                                endPoint: .bottomTrailing
                            )
                        )
                        .shadow(color: Color(hex: "#F5A623").opacity(0.2), radius: 4, x: 0, y: 2)

                    Text("Ders qediya!")
                        .font(.title3)
                        .foregroundColor(Color(hex: "#3C3C3C").opacity(0.7))
                }

                // MARK: Score cards
                HStack(spacing: 16) {
                    scoreCard(
                        icon: "checkmark.circle.fill",
                        iconColor: Color(hex: "#58CC02"),
                        label: "Rast",
                        value: "\(result.correctCount)/\(result.totalCount)"
                    )
                    scoreCard(
                        icon: "percent",
                        iconColor: Color(hex: "#F5A623"),
                        label: "Rastbûn",
                        value: "\(Int(result.accuracy * 100))%"
                    )
                }

                // MARK: XP Banner
                HStack(spacing: 10) {
                    Image(systemName: "bolt.fill")
                        .foregroundColor(Color(hex: "#F5A623"))
                    Text("+\(result.xpEarned) XP")
                        .font(.title2)
                        .fontWeight(.black)
                        .foregroundColor(Color(hex: "#3C3C3C"))
                }
                .padding(.horizontal, 28)
                .padding(.vertical, 14)
                .background(
                    Capsule()
                        .fill(Color(hex: "#F5A623").opacity(0.15))
                        .overlay(
                            Capsule()
                                .stroke(Color(hex: "#F5A623").opacity(0.4), lineWidth: 2)
                        )
                )

                Spacer()

                // MARK: Return Button
                PrimaryButton(label: "Veger\u{00EE}n") {
                    router.navigateToRoot()
                }
                .padding(.horizontal, 24)
                .padding(.bottom, 40)
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                animateScore = true
            }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                withAnimation(.easeOut(duration: 0.8)) {
                    animateStars = true
                }
            }
        }
    }

    // MARK: - Score Card

    @ViewBuilder
    private func scoreCard(icon: String, iconColor: Color, label: String, value: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(iconColor)
            Text(value)
                .font(.title)
                .fontWeight(.black)
                .foregroundColor(Color(hex: "#3C3C3C"))
            Text(label)
                .font(.caption)
                .foregroundColor(Color(hex: "#3C3C3C").opacity(0.6))
        }
        .frame(maxWidth: .infinity)
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
        )
    }

    // MARK: - Decorative Stars

    private var decorativeStars: some View {
        GeometryReader { geo in
            ForEach(0..<18, id: \.self) { i in
                let x = CGFloat.random(in: 0...geo.size.width)
                let y = CGFloat.random(in: 0...geo.size.height)
                let size = CGFloat.random(in: 8...22)
                let delay = Double(i) * 0.06

                Image(systemName: "star.fill")
                    .font(.system(size: size))
                    .foregroundColor(Color(hex: "#F5A623").opacity(Double.random(in: 0.1...0.35)))
                    .position(x: x, y: y)
                    .scaleEffect(animateStars ? 1.0 : 0.0)
                    .opacity(animateStars ? 1 : 0)
                    .animation(.spring(response: 0.5).delay(delay), value: animateStars)
            }
        }
        .allowsHitTesting(false)
    }
}

#Preview {
    LessonCompleteView(result: LessonResult(correctCount: 4, totalCount: 5, xpEarned: 40))
        .environment(AppRouter())
}
