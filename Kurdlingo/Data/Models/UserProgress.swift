import Foundation
import SwiftData

@Model
final class UserProgress {
    var id: UUID
    var userId: UUID
    var lessonUnitId: UUID
    var status: String = "locked"
    var lessonsCompleted: Int = 0
    var xpEarned: Int = 0
    var stars: Int = 0
    var updatedAt: Date = Date()
    /// Local-only — never synced directly.
    var isDirty: Bool = true

    init(
        id: UUID = UUID(),
        userId: UUID,
        lessonUnitId: UUID,
        status: String = "locked",
        lessonsCompleted: Int = 0,
        xpEarned: Int = 0,
        stars: Int = 0,
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.userId = userId
        self.lessonUnitId = lessonUnitId
        self.status = status
        self.lessonsCompleted = lessonsCompleted
        self.xpEarned = xpEarned
        self.stars = stars
        self.updatedAt = updatedAt
        self.isDirty = true
    }
}
