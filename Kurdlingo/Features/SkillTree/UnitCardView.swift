import SwiftUI

struct UnitCardView: View {
    let unit: LessonUnit
    let progress: UserProgress?
    let isUnlocked: Bool
    let onTap: () -> Void

    private var xpEarned: Int { progress?.xpEarned ?? 0 }
    private var stars: Int { progress?.stars ?? 0 }

    var body: some View {
        Button(action: { if isUnlocked { onTap() } }) {
            HStack(spacing: 16) {
                // Node icon
                ZStack {
                    if isUnlocked {
                        sunShape
                            .fill(
                                LinearGradient(
                                    colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                                    startPoint: .topLeading,
                                    endPoint: .bottomTrailing
                                )
                            )
                    } else {
                        sunShape
                            .fill(Color.gray.opacity(0.3))
                    }

                    Image(systemName: isUnlocked ? "star.fill" : "lock.fill")
                        .font(.title2)
                        .foregroundColor(isUnlocked ? .white : .gray)
                }
                .frame(width: 60, height: 60)

                // Text content
                VStack(alignment: .leading, spacing: 4) {
                    Text("Yeke \(unit.unitNumber)  ·  \(unit.level)")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(isUnlocked ? Color(hex: "#D4891C") : .gray)

                    Text(unit.titleKurmanji)
                        .font(.headline)
                        .fontWeight(.bold)
                        .foregroundColor(isUnlocked ? Color(hex: "#3C3C3C") : .gray)

                    Text(unit.titleEnglish)
                        .font(.subheadline)
                        .foregroundColor(isUnlocked ? Color(hex: "#3C3C3C").opacity(0.7) : .gray.opacity(0.6))

                    if isUnlocked {
                        starRow
                    }
                }

                Spacer()

                // Chevron
                Image(systemName: isUnlocked ? "chevron.right" : "lock.fill")
                    .foregroundColor(isUnlocked ? Color(hex: "#F5A623") : .gray.opacity(0.4))
            }
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(isUnlocked ? Color(hex: "#FFF8EE") : Color.gray.opacity(0.08))
                    .shadow(
                        color: isUnlocked ? Color(hex: "#F5A623").opacity(0.18) : .clear,
                        radius: 8, x: 0, y: 4
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(
                        isUnlocked
                            ? LinearGradient(colors: [Color(hex: "#F5A623").opacity(0.4), Color(hex: "#D4891C").opacity(0.2)],
                                             startPoint: .topLeading, endPoint: .bottomTrailing)
                            : LinearGradient(colors: [Color.gray.opacity(0.15)], startPoint: .top, endPoint: .bottom),
                        lineWidth: 1.5
                    )
            )
        }
        .buttonStyle(.plain)
        .disabled(!isUnlocked)
    }

    // MARK: - Sun / star shape (21-pointed approximation via Path)

    private var sunShape: some Shape {
        SunShape(points: 21)
    }

    private var starRow: some View {
        HStack(spacing: 2) {
            ForEach(0..<3) { i in
                Image(systemName: i < stars ? "star.fill" : "star")
                    .font(.caption2)
                    .foregroundColor(i < stars ? Color(hex: "#F5A623") : Color.gray.opacity(0.3))
            }
            if xpEarned > 0 {
                Text("\(xpEarned) XP")
                    .font(.caption2)
                    .foregroundColor(Color(hex: "#D4891C"))
                    .padding(.leading, 4)
            }
        }
    }
}

// MARK: - Sun Shape (21-pointed)

struct SunShape: Shape {
    let points: Int

    func path(in rect: CGRect) -> Path {
        var path = Path()
        let center = CGPoint(x: rect.midX, y: rect.midY)
        let outerR = min(rect.width, rect.height) / 2
        let innerR = outerR * 0.65
        let totalPoints = points * 2

        for i in 0..<totalPoints {
            let angle = (Double(i) / Double(totalPoints)) * 2 * .pi - .pi / 2
            let radius = i.isMultiple(of: 2) ? outerR : innerR
            let x = center.x + CGFloat(cos(angle)) * radius
            let y = center.y + CGFloat(sin(angle)) * radius
            if i == 0 {
                path.move(to: CGPoint(x: x, y: y))
            } else {
                path.addLine(to: CGPoint(x: x, y: y))
            }
        }
        path.closeSubpath()
        return path
    }
}

#Preview {
    VStack(spacing: 16) {
        UnitCardView(
            unit: LessonUnit(level: "A1.1", unitNumber: 1,
                             titleKurmanji: "Silav \u{00FB} Nas\u{00EE}n",
                             titleEnglish: "Greetings", requiredXP: 0),
            progress: nil,
            isUnlocked: true,
            onTap: {}
        )
        UnitCardView(
            unit: LessonUnit(level: "A1.2", unitNumber: 2,
                             titleKurmanji: "Jimare",
                             titleEnglish: "Numbers", requiredXP: 50),
            progress: nil,
            isUnlocked: false,
            onTap: {}
        )
    }
    .padding()
    .background(Color(hex: "#FFF8EE"))
}
