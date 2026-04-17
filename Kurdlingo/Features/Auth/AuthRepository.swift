import Foundation
import Supabase

final class AuthRepository {

    private var auth: AuthClient { SupabaseManager.shared.client.auth }

    // MARK: - Sign Up

    @discardableResult
    func signUp(email: String, password: String) async throws -> User {
        let session = try await auth.signUp(email: email, password: password)
        return session.user
    }

    // MARK: - Sign In

    @discardableResult
    func signIn(email: String, password: String) async throws -> User {
        let session = try await auth.signIn(email: email, password: password)
        return session.user
    }

    // MARK: - Sign Out

    func signOut() async throws {
        try await auth.signOut()
    }

    // MARK: - Current User

    var currentUser: User? {
        get async {
            try? await auth.session.user
        }
    }
}
