import Foundation
import SwiftData
import Observation

@Observable
final class SkillTreeViewModel {
    private(set) var units: [LessonUnit] = []
    private(set) var progressMap: [UUID: UserProgress] = [:]
    private var modelContext: ModelContext?

    // MARK: - Load

    func load(context: ModelContext) {
        self.modelContext = context
        loadUnits(from: context)
        loadProgress(from: context)
    }

    private func loadUnits(from context: ModelContext) {
        let descriptor = FetchDescriptor<LessonUnit>(
            sortBy: [SortDescriptor(\.unitNumber)]
        )
        units = (try? context.fetch(descriptor)) ?? []
    }

    private func loadProgress(from context: ModelContext) {
        let descriptor = FetchDescriptor<UserProgress>()
        let allProgress = (try? context.fetch(descriptor)) ?? []
        progressMap = Dictionary(uniqueKeysWithValues: allProgress.map { ($0.lessonUnitId, $0) })
    }

    // MARK: - Helpers

    func progressFor(unit: LessonUnit) -> UserProgress? {
        progressMap[unit.id]
    }

    func isUnlocked(_ unit: LessonUnit) -> Bool {
        if unit.requiredXP == 0 { return true }
        let totalXP = progressMap.values.reduce(0) { $0 + $1.xpEarned }
        return totalXP >= unit.requiredXP
    }
}
