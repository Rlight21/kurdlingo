import Foundation
import Observation

@Observable
final class AuthViewModel {
    var email: String = ""
    var password: String = ""
    var confirmPassword: String = ""
    var isLoading: Bool = false
    var errorMessage: String? = nil
    var isAuthenticated: Bool = false

    private let repository = AuthRepository()

    // MARK: - Validation

    private var isValidEmail: Bool {
        let pattern = #"^[A-Za-z0-9._%+\-]+@[A-Za-z0-9.\-]+\.[A-Za-z]{2,}$"#
        return email.range(of: pattern, options: .regularExpression) != nil
    }

    // MARK: - Login

    func login() async {
        guard !isLoading else { return }
        errorMessage = nil

        guard isValidEmail else {
            errorMessage = "Navnîşana e-nameyê ne derbasdar e."
            return
        }
        guard !password.isEmpty else {
            errorMessage = "Şîfre pêwist e."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await repository.signIn(email: email, password: password)
            isAuthenticated = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Register

    func register() async {
        guard !isLoading else { return }
        errorMessage = nil

        guard isValidEmail else {
            errorMessage = "Navnîşana e-nameyê ne derbasdar e."
            return
        }
        guard password.count >= 8 else {
            errorMessage = "Şîfre divê herî kêm 8 tîp be."
            return
        }
        guard password == confirmPassword else {
            errorMessage = "Şîfreyên hatine nivîsandin li hev nakin."
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            _ = try await repository.signUp(email: email, password: password)
            isAuthenticated = true
        } catch {
            errorMessage = error.localizedDescription
        }
    }

    // MARK: - Logout

    func logout() async {
        do {
            try await repository.signOut()
            isAuthenticated = false
            email = ""
            password = ""
            confirmPassword = ""
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
