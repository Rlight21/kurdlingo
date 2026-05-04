import Foundation
import SwiftData
import Observation

@Observable
final class LessonViewModel {
    private(set) var cards: [FSRSCard] = []
    private(set) var vocabItems: [String: VocabularyItem] = [:]    // keyed by vocab item id string
    private(set) var allVocabPool: [VocabularyItem] = []
    private(set) var currentIndex: Int = 0
    private(set) var result: LessonResult = LessonResult(correctCount: 0, totalCount: 0, xpEarned: 0)
    private(set) var isComplete: Bool = false

    private var correctCount: Int = 0
    private var modelContext: ModelContext?
    private let scheduler = FSRSScheduler()

    // MARK: - Load

    func loadLesson(unitId: UUID, context: ModelContext) async {
        self.modelContext = context

        let authUserId = (try? await SupabaseManager.shared.client.auth.session.user.id) ?? UUID()

        // Fetch vocabulary items for this unit
        let unitDescriptor = FetchDescriptor<LessonUnit>(
            predicate: #Predicate { $0.id == unitId }
        )
        guard let unit = try? context.fetch(unitDescriptor).first else { return }

        let vocabDescriptor = FetchDescriptor<VocabularyItem>()
        let allVocab = (try? context.fetch(vocabDescriptor)) ?? []
        allVocabPool = allVocab

        // Filter to this unit's vocab, or use all if ids not set
        let unitVocab: [VocabularyItem]
        if unit.vocabularyItemIds.isEmpty {
            unitVocab = allVocab
        } else {
            let idSet = Set(unit.vocabularyItemIds)
            unitVocab = allVocab.filter { idSet.contains($0.id.uuidString) }
        }

        // Fall back to entire pool if unit vocab is empty (seed not yet synced)
        let lessonVocab = unitVocab.isEmpty ? Array(allVocab.prefix(5)) : Array(unitVocab.prefix(5))

        // Fetch or create FSRS cards for these vocab items
        var builtCards: [FSRSCard] = []
        for item in lessonVocab {
            vocabItems[item.id.uuidString] = item
            let card = fetchOrCreateCard(for: item, userId: authUserId, context: context)
            builtCards.append(card)
        }

        cards = builtCards
        currentIndex = 0
        correctCount = 0
        isComplete = false
    }

    // MARK: - Submit Answer

    /// Called after the user selects a rating for the current card.
    func submitAnswer(rating: Rating) {
        guard currentIndex < cards.count, let context = modelContext else { return }

        let card = cards[currentIndex]
        let result = scheduler.scheduleReview(card, rating: rating)
        let updated = result.card

        // Track correctness (Good or Easy = correct)
        if rating == .good || rating == .easy {
            correctCount += 1
        }

        // Persist to SwiftData
        persistCard(updated, context: context)

        // Advance
        let nextIndex = currentIndex + 1
        if nextIndex >= cards.count {
            let xp = correctCount * 10
            self.result = LessonResult(
                correctCount: correctCount,
                totalCount: cards.count,
                xpEarned: xp
            )
            isComplete = true
        } else {
            currentIndex = nextIndex
        }
    }

    // MARK: - Helpers

    var currentCard: FSRSCard? {
        guard currentIndex < cards.count else { return nil }
        return cards[currentIndex]
    }

    var currentVocabItem: VocabularyItem? {
        guard let card = currentCard else { return nil }
        return vocabItems[card.id]
    }

    func distractors(for item: VocabularyItem) -> [String] {
        MCDistractors.pick(correctSynonyms: item.glossesEN, from: allVocabPool)
    }

    // MARK: - Private helpers

    private func fetchOrCreateCard(for item: VocabularyItem, userId: UUID, context: ModelContext) -> FSRSCard {
        let itemId = item.id
        let descriptor = FetchDescriptor<FSRSCardModel>(
            predicate: #Predicate { $0.vocabularyItemId == itemId }
        )
        if let existing = try? context.fetch(descriptor).first {
            return FSRSCard(
                id: item.id.uuidString,
                stability: existing.stability,
                difficulty: existing.difficulty,
                dueDate: existing.dueDate,
                lastReview: existing.lastReview,
                reviewCount: existing.reviewCount,
                state: CardState(rawValue: existing.state) ?? .newCard
            )
        }

        // Create new card
        let newModel = FSRSCardModel(
            userId: userId,
            vocabularyItemId: item.id
        )
        context.insert(newModel)
        try? context.save()

        return FSRSCard(id: item.id.uuidString, dueDate: Date())
    }

    private func persistCard(_ card: FSRSCard, context: ModelContext) {
        guard let itemId = UUID(uuidString: card.id) else { return }
        let descriptor = FetchDescriptor<FSRSCardModel>(
            predicate: #Predicate { $0.vocabularyItemId == itemId }
        )
        guard let model = try? context.fetch(descriptor).first else { return }
        model.stability   = card.stability
        model.difficulty  = card.difficulty
        model.dueDate     = card.dueDate
        model.lastReview  = card.lastReview
        model.reviewCount = card.reviewCount
        model.state       = card.state.rawValue
        model.updatedAt   = Date()
        model.isDirty     = true
        try? context.save()
    }
}
