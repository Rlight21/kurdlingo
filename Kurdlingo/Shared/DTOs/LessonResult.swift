import Foundation

struct LessonResult: Codable, Hashable {
    let correctCount: Int
    let totalCount: Int
    let xpEarned: Int

    var accuracy: Double {
        totalCount > 0 ? Double(correctCount) / Double(totalCount) : 0
    }
}
