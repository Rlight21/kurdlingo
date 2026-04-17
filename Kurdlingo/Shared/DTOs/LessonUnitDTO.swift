import Foundation

/// Codable DTO matching the Supabase `lesson_units` table (snake_case columns).
struct LessonUnitDTO: Codable {
    let id: UUID
    let level: String
    let unitNumber: Int
    let titleKurmanji: String
    let titleEnglish: String
    let requiredXP: Int
    let vocabularyItemIds: [String]

    enum CodingKeys: String, CodingKey {
        case id
        case level
        case unitNumber      = "unit_number"
        case titleKurmanji   = "title_kurmanji"
        case titleEnglish    = "title_english"
        case requiredXP      = "required_xp"
        case vocabularyItemIds = "vocabulary_item_ids"
    }

    // MARK: - SwiftData conversion

    func toModel() -> LessonUnit {
        LessonUnit(
            id: id,
            level: level,
            unitNumber: unitNumber,
            titleKurmanji: titleKurmanji,
            titleEnglish: titleEnglish,
            requiredXP: requiredXP,
            vocabularyItemIds: vocabularyItemIds
        )
    }
}
