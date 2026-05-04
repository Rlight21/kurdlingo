import Foundation
import SwiftData
import Observation

@Observable
final class SyncService {
    private let modelContext: ModelContext
    private let vocabularyRemote = VocabularyRemote()
    private let lessonUnitsRemote = LessonUnitsRemote()
    private let cardsRemote = FSRSCardsRemote()

    private(set) var isSyncing: Bool = false
    private(set) var lastSyncError: String?

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Pull on launch

    /// Fetches vocabulary items and lesson units from Supabase and upserts them into SwiftData.
    func pullOnLaunch() async {
        guard !isSyncing else { return }
        await MainActor.run { isSyncing = true }
        await pullVocabulary()
        await pullLessonUnits()
        await MainActor.run { isSyncing = false }
    }

    private func pullVocabulary() async {
        do {
            let dtos = try await vocabularyRemote.fetchAll()
            await MainActor.run {
                let allItems = (try? modelContext.fetch(FetchDescriptor<VocabularyItem>())) ?? []
                for dto in dtos {
                    let model = dto.toModel()
                    if let existing = allItems.first(where: { $0.id == model.id }) {
                        existing.word = model.word
                        existing.pos = model.pos
                        existing.glossesEN = model.glossesEN
                        existing.ipa = model.ipa
                        existing.tags = model.tags
                        existing.difficultyRating = model.difficultyRating
                    } else {
                        modelContext.insert(model)
                    }
                }
                try? modelContext.save()
            }
        } catch {
            await MainActor.run {
                lastSyncError = "Pull vocabulary failed: \(error.localizedDescription)"
            }
        }
    }

    private func pullLessonUnits() async {
        do {
            let dtos = try await lessonUnitsRemote.fetchAll()
            await MainActor.run {
                let allUnits = (try? modelContext.fetch(FetchDescriptor<LessonUnit>())) ?? []
                for dto in dtos {
                    let model = dto.toModel()
                    if let existing = allUnits.first(where: { $0.id == model.id }) {
                        existing.level = model.level
                        existing.unitNumber = model.unitNumber
                        existing.titleKurmanji = model.titleKurmanji
                        existing.titleEnglish = model.titleEnglish
                        existing.requiredXP = model.requiredXP
                        existing.vocabularyItemIds = model.vocabularyItemIds
                    } else {
                        modelContext.insert(model)
                    }
                }
                try? modelContext.save()
            }
        } catch {
            await MainActor.run {
                lastSyncError = "Pull lesson units failed: \(error.localizedDescription)"
            }
        }
    }

    // MARK: - Push dirty cards

    /// Pushes locally-modified FSRS cards to Supabase. Retries up to 5 times on failure.
    func pushDirty() async {
        let maxAttempts = 5
        var attempts = 0

        while attempts < maxAttempts {
            attempts += 1
            do {
                // Convert to Sendable types on MainActor before crossing actor boundary.
                let (dtos, modelIDs) = try await MainActor.run {
                    let descriptor = FetchDescriptor<FSRSCardModel>(
                        predicate: #Predicate { $0.isDirty == true }
                    )
                    let cards = try modelContext.fetch(descriptor)
                    return (cards.map { $0.toDTO() }, cards.map { $0.persistentModelID })
                }

                guard !dtos.isEmpty else { return }

                try await cardsRemote.upsertBatch(dtos)

                await MainActor.run {
                    for id in modelIDs {
                        guard let card = modelContext.model(for: id) as? FSRSCardModel else { continue }
                        card.isDirty = false
                        card.updatedAt = Date()
                    }
                    try? modelContext.save()
                    lastSyncError = nil
                }
                return
            } catch {
                if attempts >= maxAttempts {
                    await MainActor.run {
                        lastSyncError = "Push failed after \(maxAttempts) attempts: \(error.localizedDescription)"
                    }
                }
                try? await Task.sleep(nanoseconds: UInt64(attempts) * 500_000_000)
            }
        }
    }
}
