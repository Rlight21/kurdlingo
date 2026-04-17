import Foundation
import SwiftData

@Model
final class VocabularyItem {
    var id: UUID
    var word: String
    var pos: String
    var glossesEN: [String]
    var ipa: String?
    var tags: [String]
    var difficultyRating: Double
    var isDirty: Bool = false

    init(
        id: UUID = UUID(),
        word: String,
        pos: String,
        glossesEN: [String],
        ipa: String? = nil,
        tags: [String] = [],
        difficultyRating: Double = 1.0
    ) {
        self.id = id
        self.word = word
        self.pos = pos
        self.glossesEN = glossesEN
        self.ipa = ipa
        self.tags = tags
        self.difficultyRating = difficultyRating
    }

    /// Primary English gloss — shown in exercises and as the "correct" label.
    var englishGloss: String { glossesEN.first ?? "" }
}
