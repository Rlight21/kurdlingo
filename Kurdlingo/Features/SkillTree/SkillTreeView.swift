import SwiftUI
import SwiftData

struct SkillTreeView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(AppRouter.self) private var router
    @Environment(SyncService.self) private var syncService
    @State private var viewModel = SkillTreeViewModel()

    var body: some View {
        ZStack {
            Color(hex: "#FFF8EE")
                .ignoresSafeArea()

            if syncService.isSyncing && viewModel.units.isEmpty {
                ProgressView()
                    .tint(Color(hex: "#F5A623"))
            } else {
                ScrollView {
                    VStack(spacing: 0) {
                        // MARK: Header
                        headerView

                        // MARK: Unit Cards
                        LazyVStack(spacing: 16) {
                            ForEach(viewModel.units, id: \.id) { unit in
                                UnitCardView(
                                    unit: unit,
                                    progress: viewModel.progressFor(unit: unit),
                                    isUnlocked: viewModel.isUnlocked(unit),
                                    onTap: {
                                        router.navigate(to: .lesson(unitId: unit.id))
                                    }
                                )
                            }
                        }
                        .padding(.horizontal, 20)
                        .padding(.bottom, 32)
                    }
                }
            }
        }
        .navigationBarHidden(true)
        .task {
            await syncService.pullOnLaunch()
            viewModel.load(context: modelContext)
        }
    }

    // MARK: - Header

    private var headerView: some View {
        ZStack {
            LinearGradient(
                colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea(edges: .top)

            VStack(spacing: 6) {
                HStack {
                    Image(systemName: "bird.fill")
                        .font(.title)
                        .foregroundColor(.white.opacity(0.9))
                    Text("KURDLINGO")
                        .font(.system(size: 26, weight: .black))
                        .foregroundColor(.white)
                        .kerning(2)
                }
                Text("Bi me re Kurmancî fêr bibe!")
                    .font(.subheadline)
                    .foregroundColor(.white.opacity(0.85))
            }
            .padding(.vertical, 24)
        }
        .frame(maxWidth: .infinity)
        .padding(.bottom, 24)
    }
}

#Preview {
    NavigationStack {
        SkillTreeView()
    }
    .environment(AppRouter())
    .modelContainer(for: [LessonUnit.self, UserProgress.self, VocabularyItem.self, FSRSCardModel.self], inMemory: true)
}
