import Foundation

/// Codable DTO matching the Supabase `vocabulary_items` table (snake_case columns).
struct VocabularyItemDTO: Codable {
    let id: UUID
    let word: String
    let pos: String
    let glosses: GlossesDTO
    let ipa: String?
    let tags: [String]
    let difficultyRating: Double

    enum CodingKeys: String, CodingKey {
        case id
        case word
        case pos
        case glosses
        case ipa
        case tags
        case difficultyRating = "difficulty_rating"
    }

    /// Nested struct to decode the `glosses` JSONB column (e.g. `{"en": "Hello"}`).
    struct GlossesDTO: Codable {
        let en: String

        enum CodingKeys: String, CodingKey {
            case en
        }
    }

    // MARK: - SwiftData conversion

    func toModel() -> VocabularyItem {
        VocabularyItem(
            id: id,
            word: word,
            pos: pos,
            glossesEN: glosses.en,
            ipa: ipa,
            tags: tags,
            difficultyRating: difficultyRating
        )
    }
}
