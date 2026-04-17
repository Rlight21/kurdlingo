import Foundation
import Supabase

// MARK: - DTO

/// Codable DTO matching Supabase `fsrs_cards` table. `isDirty` is intentionally excluded.
struct FSRSCardDTO: Codable {
    let id: UUID
    let userId: UUID
    let vocabularyItemId: UUID
    var stability: Double
    var difficulty: Double
    var dueDate: Date
    var lastReview: Date?
    var reviewCount: Int
    var state: String
    var updatedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case userId          = "user_id"
        case vocabularyItemId = "vocabulary_item_id"
        case stability
        case difficulty
        case dueDate         = "due_date"
        case lastReview      = "last_review"
        case reviewCount     = "review_count"
        case state
        case updatedAt       = "updated_at"
    }

    // MARK: Conversions

    func toModel(userId: UUID) -> FSRSCardModel {
        let m = FSRSCardModel(
            id: id,
            userId: userId,
            vocabularyItemId: vocabularyItemId,
            stability: stability,
            difficulty: difficulty,
            dueDate: dueDate,
            lastReview: lastReview,
            reviewCount: reviewCount,
            state: state,
            updatedAt: updatedAt
        )
        m.isDirty = false
        return m
    }
}

extension FSRSCardModel {
    func toDTO() -> FSRSCardDTO {
        FSRSCardDTO(
            id: id,
            userId: userId,
            vocabularyItemId: vocabularyItemId,
            stability: stability,
            difficulty: difficulty,
            dueDate: dueDate,
            lastReview: lastReview,
            reviewCount: reviewCount,
            state: state,
            updatedAt: updatedAt
        )
    }
}

// MARK: - Remote

struct FSRSCardsRemote {
    private let client = SupabaseManager.shared.client

    /// Fetches all FSRS cards belonging to the given user.
    func fetchByUser(userId: UUID) async throws -> [FSRSCardDTO] {
        let response: [FSRSCardDTO] = try await client
            .from("fsrs_cards")
            .select()
            .eq("user_id", value: userId.uuidString)
            .execute()
            .value
        return response
    }

    /// Upserts a batch of cards. Supabase handles ON CONFLICT via the table's primary key.
    func upsertBatch(_ cards: [FSRSCardDTO]) async throws {
        guard !cards.isEmpty else { return }
        try await client
            .from("fsrs_cards")
            .upsert(cards)
            .execute()
    }
}
