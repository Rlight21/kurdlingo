import SwiftUI

struct MCExerciseView: View {
    let card: FSRSCard
    let vocabularyItem: VocabularyItem
    let distractors: [String]
    let currentIndex: Int
    let totalCount: Int
    let onRate: (Rating) -> Void

    @State private var selectedAnswer: String? = nil
    @State private var showRating: Bool = false
    @State private var shuffledAnswers: [String] = []

    private var correctAnswer: String { vocabularyItem.englishGloss }

    // Kurdish labels for ratings
    private let ratingLabels: [(Rating, String, Color)] = [
        (.again, "Dîsa",  Color.red),
        (.hard,  "Zor",   Color.orange),
        (.good,  "Ba\u{015F}", Color(hex: "#58CC02")),
        (.easy,  "H\u{00EA}san", Color.blue)
    ]

    var body: some View {
        VStack(spacing: 0) {
            // MARK: Progress bar
            progressBar

            ScrollView {
                VStack(spacing: 28) {
                    // MARK: Prompt
                    promptCard

                    // MARK: Answer pills
                    answerGrid

                    // MARK: Rating buttons (post-selection)
                    if showRating {
                        ratingSection
                            .transition(.move(edge: .bottom).combined(with: .opacity))
                    }

                    Spacer(minLength: 20)
                }
                .padding(.horizontal, 20)
                .padding(.top, 20)
            }
        }
        .animation(.spring(response: 0.4, dampingFraction: 0.8), value: showRating)
        .onAppear { setupAnswers() }
        .onChange(of: card.id) { _, _ in
            selectedAnswer = nil
            showRating = false
            setupAnswers()
        }
    }

    // MARK: - Progress Bar

    private var progressBar: some View {
        GeometryReader { geo in
            ZStack(alignment: .leading) {
                Rectangle()
                    .fill(Color.gray.opacity(0.15))
                    .frame(height: 8)

                Rectangle()
                    .fill(
                        LinearGradient(
                            colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                            startPoint: .leading,
                            endPoint: .trailing
                        )
                    )
                    .frame(
                        width: totalCount > 0
                            ? geo.size.width * CGFloat(currentIndex) / CGFloat(totalCount)
                            : 0,
                        height: 8
                    )
                    .animation(.easeInOut, value: currentIndex)
            }
        }
        .frame(height: 8)
        .clipShape(Capsule())
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 4)
    }

    // MARK: - Prompt Card

    private var promptCard: some View {
        VStack(spacing: 12) {
            Text("Wateya vê peyvê çi ye?")
                .font(.subheadline)
                .foregroundColor(Color(hex: "#3C3C3C").opacity(0.6))

            Text(vocabularyItem.word)
                .font(.system(size: 42, weight: .black))
                .foregroundStyle(
                    LinearGradient(
                        colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .multilineTextAlignment(.center)

            if let ipa = vocabularyItem.ipa {
                Text("/\(ipa)/")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Text(vocabularyItem.pos)
                .font(.caption2)
                .fontWeight(.semibold)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(Color(hex: "#F5A623").opacity(0.15))
                .clipShape(Capsule())
                .foregroundColor(Color(hex: "#D4891C"))
        }
        .frame(maxWidth: .infinity)
        .padding(24)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color(hex: "#FFF8EE"))
                .shadow(color: Color(hex: "#F5A623").opacity(0.12), radius: 10, x: 0, y: 4)
        )
    }

    // MARK: - Answer Grid

    private var answerGrid: some View {
        LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
            ForEach(shuffledAnswers, id: \.self) { answer in
                answerPill(answer)
            }
        }
    }

    @ViewBuilder
    private func answerPill(_ answer: String) -> some View {
        let isSelected = selectedAnswer == answer
        let isCorrect = answer == correctAnswer
        let pillColor: Color = {
            guard isSelected || showRating else { return .white }
            if isCorrect { return Color(hex: "#58CC02") }
            if isSelected { return .red }
            return .white
        }()
        let textColor: Color = {
            guard isSelected || (showRating && isCorrect) else { return Color(hex: "#3C3C3C") }
            if isCorrect || isSelected { return .white }
            return Color(hex: "#3C3C3C")
        }()

        Button {
            guard selectedAnswer == nil else { return }
            withAnimation(.spring(response: 0.3)) {
                selectedAnswer = answer
                showRating = true
            }
        } label: {
            Text(answer)
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(textColor)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, minHeight: 56)
                .padding(12)
                .background(
                    RoundedRectangle(cornerRadius: 14)
                        .fill(pillColor)
                        .shadow(color: Color.black.opacity(0.07), radius: 4, x: 0, y: 2)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 14)
                        .stroke(
                            isCorrect && showRating
                                ? Color(hex: "#58CC02")
                                : isSelected && showRating
                                    ? Color.red
                                    : Color.gray.opacity(0.2),
                            lineWidth: 2
                        )
                )
        }
        .buttonStyle(.plain)
        .disabled(selectedAnswer != nil)
        .scaleEffect(isSelected ? 0.97 : 1.0)
    }

    // MARK: - Rating Section

    private var ratingSection: some View {
        VStack(spacing: 12) {
            Divider()

            Text("Çawa zanîbû?")
                .font(.subheadline)
                .fontWeight(.semibold)
                .foregroundColor(Color(hex: "#3C3C3C"))

            HStack(spacing: 10) {
                ForEach(ratingLabels, id: \.0) { rating, label, color in
                    Button {
                        onRate(rating)
                    } label: {
                        Text(label)
                            .font(.subheadline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, minHeight: 48)
                            .background(
                                RoundedRectangle(cornerRadius: 12)
                                    .fill(color)
                                    .shadow(color: color.opacity(0.4), radius: 4, x: 0, y: 2)
                            )
                    }
                    .buttonStyle(.plain)
                }
            }
        }
        .padding(.top, 4)
    }

    // MARK: - Helpers

    private func setupAnswers() {
        shuffledAnswers = ([correctAnswer] + distractors).shuffled()
    }
}

#Preview {
    let item = VocabularyItem(word: "Silav", pos: "noun", glossesEN: ["Hello", "Greeting"], tags: ["A1"])
    let card = FSRSCard(id: UUID().uuidString, dueDate: Date())
    let distractors = ["Thank you", "Yes", "No"]

    MCExerciseView(
        card: card,
        vocabularyItem: item,
        distractors: distractors,
        currentIndex: 1,
        totalCount: 5,
        onRate: { _ in }
    )
    .padding()
    .background(Color(hex: "#FFF8EE"))
}
