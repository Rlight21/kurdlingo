import Foundation
import Supabase

// MARK: - DTO

struct UserProgressDTO: Codable {
    let id: UUID
    let userId: UUID
    let lessonUnitId: UUID
    var status: String
    var lessonsCompleted: Int
    var xpEarned: Int
    var stars: Int
    var updatedAt: Date

    enum CodingKeys: String, CodingKey {
        case id
        case userId          = "user_id"
        case lessonUnitId    = "lesson_unit_id"
        case status
        case lessonsCompleted = "lessons_completed"
        case xpEarned        = "xp_earned"
        case stars
        case updatedAt       = "updated_at"
    }
}

extension UserProgress {
    func toDTO() -> UserProgressDTO {
        UserProgressDTO(
            id: id,
            userId: userId,
            lessonUnitId: lessonUnitId,
            status: status,
            lessonsCompleted: lessonsCompleted,
            xpEarned: xpEarned,
            stars: stars,
            updatedAt: updatedAt
        )
    }
}

// MARK: - Remote

struct UserProgressRemote {
    private let client = SupabaseManager.shared.client

    /// Upserts a single user-progress row. ON CONFLICT is handled by Supabase (primary key).
    func upsertProgress(_ progress: UserProgressDTO) async throws {
        try await client
            .from("user_progress")
            .upsert(progress)
            .execute()
    }
}
