import SwiftUI
import SwiftData

struct LessonView: View {
    let unitId: UUID
    @Environment(\.modelContext) private var modelContext
    @Environment(AppRouter.self) private var router
    @State private var viewModel = LessonViewModel()
    @State private var isLoading: Bool = true

    var body: some View {
        ZStack {
            Color(hex: "#FFF8EE")
                .ignoresSafeArea()

            if isLoading {
                ProgressView()
                    .tint(Color(hex: "#F5A623"))
            } else if viewModel.isComplete {
                // Navigate to complete screen
                Color.clear
                    .onAppear {
                        router.navigate(to: .lessonComplete(result: viewModel.result))
                    }
            } else if let card = viewModel.currentCard,
                      let item = viewModel.currentVocabItem {
                MCExerciseView(
                    card: card,
                    vocabularyItem: item,
                    distractors: viewModel.distractors(for: item),
                    currentIndex: viewModel.currentIndex,
                    totalCount: viewModel.cards.count,
                    onRate: { rating in
                        viewModel.submitAnswer(rating: rating)
                    }
                )
            } else {
                VStack(spacing: 16) {
                    Image(systemName: "exclamationmark.triangle")
                        .font(.largeTitle)
                        .foregroundColor(Color(hex: "#F5A623"))
                    Text("Ders hate barkirin.")
                        .font(.headline)
                        .foregroundColor(Color(hex: "#3C3C3C"))
                    Button("Vegere") { router.navigateBack() }
                }
            }
        }
        .navigationBarHidden(true)
        .task {
            await viewModel.loadLesson(unitId: unitId, context: modelContext)
            isLoading = false
        }
    }
}

#Preview {
    LessonView(unitId: UUID())
        .environment(AppRouter())
        .modelContainer(for: [LessonUnit.self, UserProgress.self, VocabularyItem.self, FSRSCardModel.self], inMemory: true)
}
