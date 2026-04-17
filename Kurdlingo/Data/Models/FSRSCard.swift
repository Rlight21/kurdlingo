import Foundation
import SwiftData

/// SwiftData persisted FSRS card. Mirrors the Supabase `fsrs_cards` table.
/// `isDirty` is local-only and excluded from Codable.
@Model
final class FSRSCardModel {
    var id: UUID
    var userId: UUID
    var vocabularyItemId: UUID
    var stability: Double = 0.0
    var difficulty: Double = 0.3
    var dueDate: Date = Date()
    var lastReview: Date? = nil
    var reviewCount: Int = 0
    var state: String = "new"
    var updatedAt: Date = Date()
    /// Local-only flag — never synced to Supabase.
    var isDirty: Bool = true

    init(
        id: UUID = UUID(),
        userId: UUID,
        vocabularyItemId: UUID,
        stability: Double = 0.0,
        difficulty: Double = 0.3,
        dueDate: Date = Date(),
        lastReview: Date? = nil,
        reviewCount: Int = 0,
        state: String = "new",
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.userId = userId
        self.vocabularyItemId = vocabularyItemId
        self.stability = stability
        self.difficulty = difficulty
        self.dueDate = dueDate
        self.lastReview = lastReview
        self.reviewCount = reviewCount
        self.state = state
        self.updatedAt = updatedAt
        self.isDirty = true
    }
}

// MARK: - Codable bridge (excludes isDirty)

extension FSRSCardModel {
    enum CodingKeys: String, CodingKey {
        case id
        case userId         = "user_id"
        case vocabularyItemId = "vocabulary_item_id"
        case stability
        case difficulty
        case dueDate        = "due_date"
        case lastReview     = "last_review"
        case reviewCount    = "review_count"
        case state
        case updatedAt      = "updated_at"
        // isDirty intentionally omitted
    }
}
