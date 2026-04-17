import SwiftUI
import Observation

// MARK: - Routes

enum AppRoute: Hashable {
    case skillTree
    case lesson(unitId: UUID)
    case lessonComplete(result: LessonResult)
}

// MARK: - Router (Observable state object)

@Observable
final class AppRouter {
    var path: NavigationPath = NavigationPath()
    var isAuthenticated: Bool = false

    func navigate(to route: AppRoute) {
        path.append(route)
    }

    func navigateBack() {
        guard !path.isEmpty else { return }
        path.removeLast()
    }

    func navigateToRoot() {
        path = NavigationPath()
    }
}

// MARK: - Root View

/// The root SwiftUI view that guards auth and provides NavigationStack routing.
struct RootView: View {
    @State private var router = AppRouter()
    @State private var authChecked: Bool = false

    var body: some View {
        Group {
            if !authChecked {
                Color(hex: "#FFF8EE")
                    .ignoresSafeArea()
                    .overlay(
                        ProgressView()
                            .tint(Color(hex: "#F5A623"))
                    )
                    .task { await checkAuth() }
            } else if !router.isAuthenticated {
                AuthView()
                    .environment(router)
            } else {
                NavigationStack(path: Bindable(router).path) {
                    SkillTreeView()
                        .navigationDestination(for: AppRoute.self) { route in
                            destinationView(for: route)
                        }
                }
                .environment(router)
            }
        }
    }

    @ViewBuilder
    private func destinationView(for route: AppRoute) -> some View {
        switch route {
        case .skillTree:
            SkillTreeView()
        case .lesson(let unitId):
            LessonView(unitId: unitId)
        case .lessonComplete(let result):
            LessonCompleteView(result: result)
        }
    }

    private func checkAuth() async {
        let repo = AuthRepository()
        let user = await repo.currentUser
        router.isAuthenticated = user != nil
        authChecked = true
    }
}

#Preview {
    RootView()
        .modelContainer(
            for: [LessonUnit.self, UserProgress.self, VocabularyItem.self, FSRSCardModel.self],
            inMemory: true
        )
}
