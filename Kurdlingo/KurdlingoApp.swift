import SwiftUI
import SwiftData

@main
struct KurdlingoApp: App {
    @Environment(\.scenePhase) private var scenePhase

    let modelContainer: ModelContainer
    let syncService: SyncService

    init() {
        do {
            let schema = Schema([
                FSRSCardModel.self,
                VocabularyItem.self,
                LessonUnit.self,
                UserProgress.self
            ])
            let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
            modelContainer = try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
        syncService = SyncService(modelContext: modelContainer.mainContext)
    }

    var body: some Scene {
        WindowGroup {
            AppRouter()
                .modelContainer(modelContainer)
                .environment(syncService)
                .task {
                    await syncService.pullOnLaunch()
                }
        }
        .onChange(of: scenePhase) { _, newPhase in
            if newPhase == .active {
                Task {
                    await syncService.pushDirty()
                }
            }
        }
    }
}
