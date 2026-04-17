import Foundation
import SwiftData

@Model
final class LessonUnit {
    var id: UUID
    var level: String
    var unitNumber: Int
    var titleKurmanji: String
    var titleEnglish: String
    var requiredXP: Int
    var vocabularyItemIds: [String]

    init(
        id: UUID = UUID(),
        level: String,
        unitNumber: Int,
        titleKurmanji: String,
        titleEnglish: String,
        requiredXP: Int,
        vocabularyItemIds: [String] = []
    ) {
        self.id = id
        self.level = level
        self.unitNumber = unitNumber
        self.titleKurmanji = titleKurmanji
        self.titleEnglish = titleEnglish
        self.requiredXP = requiredXP
        self.vocabularyItemIds = vocabularyItemIds
    }
}
