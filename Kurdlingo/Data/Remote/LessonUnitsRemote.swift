import Foundation
import Supabase

struct LessonUnitsRemote {
    private let client = SupabaseManager.shared.client

    func fetchAll() async throws -> [LessonUnitDTO] {
        let response: [LessonUnitDTO] = try await client
            .from("lesson_units")
            .select()
            .order("unit_number")
            .execute()
            .value
        return response
    }
}
