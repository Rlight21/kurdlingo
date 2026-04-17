import Foundation
import SwiftData
import Observation

@Observable
final class SyncService {
    private let modelContext: ModelContext
    private let vocabularyRemote = VocabularyRemote()
    private let cardsRemote = FSRSCardsRemote()

    private(set) var isSyncing: Bool = false
    private(set) var lastSyncError: String?

    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }

    // MARK: - Pull on launch

    /// Fetches vocabulary items and lesson units from Supabase and upserts them into SwiftData.
    func pullOnLaunch() async {
        do {
            let dtos = try await vocabularyRemote.fetchAll()
            await MainActor.run {
                for dto in dtos {
                    let model = dto.toModel()
                    // Upsert: delete existing match first to avoid duplicates
                    let fetchDescriptor = FetchDescriptor<VocabularyItem>(
                        predicate: #Predicate { $0.id == model.id }
                    )
                    if let existing = try? modelContext.fetch(fetchDescriptor).first {
                        // Update in-place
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

    // MARK: - Push dirty cards

    /// Pushes locally-modified FSRS cards to Supabase. Retries up to 5 times on failure.
    func pushDirty() async {
        let maxAttempts = 5
        var attempts = 0

        while attempts < maxAttempts {
            attempts += 1
            do {
                let dirtyCards: [FSRSCardModel] = try await MainActor.run {
                    let descriptor = FetchDescriptor<FSRSCardModel>(
                        predicate: #Predicate { $0.isDirty == true }
                    )
                    return try modelContext.fetch(descriptor)
                }

                guard !dirtyCards.isEmpty else { return }

                let dtos = dirtyCards.map { $0.toDTO() }
                try await cardsRemote.upsertBatch(dtos)

                await MainActor.run {
                    for card in dirtyCards {
                        card.isDirty = false
                        card.updatedAt = Date()
                    }
                    try? modelContext.save()
                    lastSyncError = nil
                }
                return // success — exit loop
            } catch {
                if attempts >= maxAttempts {
                    await MainActor.run {
                        lastSyncError = "Push failed after \(maxAttempts) attempts: \(error.localizedDescription)"
                    }
                }
                // Brief backoff before next retry
                try? await Task.sleep(nanoseconds: UInt64(attempts) * 500_000_000)
            }
        }
    }
}
