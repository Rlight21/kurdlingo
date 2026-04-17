import Foundation

struct MCDistractors {
    /// Returns `count` distractor glosses from the pool, excluding all synonyms of the correct word.
    /// Accepts the full synonym list so no alternate translation leaks into the distractors.
    /// If the pool doesn't have enough items, duplicates are avoided but the count may be less than requested.
    static func pick(correctSynonyms: [String], from pool: [VocabularyItem], count: Int = 3) -> [String] {
        let synonymSet = Set(correctSynonyms.map { $0.lowercased() })
        let candidates = pool
            .flatMap(\.glossesEN)
            .filter { !synonymSet.contains($0.lowercased()) }

        // Shuffle and pick up to `count` unique distractors
        var seen = Set<String>()
        var result: [String] = []
        for gloss in candidates.shuffled() {
            if seen.insert(gloss).inserted {
                result.append(gloss)
                if result.count == count { break }
            }
        }

        // If we still need more (very small pool), pad with placeholder strings
        while result.count < count {
            result.append("———")
        }

        return result
    }
}
