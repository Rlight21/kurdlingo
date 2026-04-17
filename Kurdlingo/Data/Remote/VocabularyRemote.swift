import Foundation
import Supabase

struct VocabularyRemote {
    private let client = SupabaseManager.shared.client

    /// Fetches all vocabulary items from Supabase.
    func fetchAll() async throws -> [VocabularyItemDTO] {
        let response: [VocabularyItemDTO] = try await client
            .from("vocabulary_items")
            .select()
            .execute()
            .value
        return response
    }

    /// Fetches vocabulary items whose IDs are in the provided list.
    func fetchByUnit(ids: [String]) async throws -> [VocabularyItemDTO] {
        guard !ids.isEmpty else { return [] }
        let csvIds = ids.joined(separator: ",")
        let response: [VocabularyItemDTO] = try await client
            .from("vocabulary_items")
            .select()
            .in("id", values: ids)
            .execute()
            .value
        return response
    }
}
