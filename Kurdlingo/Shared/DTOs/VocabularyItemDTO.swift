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
    let unitNumber: Int?

    enum CodingKeys: String, CodingKey {
        case id
        case word
        case pos
        case glosses
        case ipa
        case tags
        case difficultyRating = "difficulty_rating"
        case unitNumber       = "unit_number"
    }

    /// Nested struct to decode the `glosses` JSONB column.
    /// Accepts both the legacy plain-string format `{"en": "Hello"}` and the
    /// current array format `{"en": ["Hello", "Greeting"]}` so old rows never crash.
    struct GlossesDTO: Codable {
        let en: [String]

        init(from decoder: Decoder) throws {
            let container = try decoder.container(keyedBy: CodingKeys.self)
            // Accept either a JSON array or a plain JSON string (legacy rows).
            if let array = try? container.decode([String].self, forKey: .en) {
                en = array
            } else if let single = try? container.decode(String.self, forKey: .en) {
                en = [single]
            } else {
                en = []
            }
        }

        enum CodingKeys: String, CodingKey { case en }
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
