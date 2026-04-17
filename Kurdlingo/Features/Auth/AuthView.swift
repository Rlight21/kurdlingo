import SwiftUI

struct AuthView: View {
    @State private var viewModel = AuthViewModel()
    @State private var selectedTab: AuthTab = .login
    @FocusState private var focusedField: AuthField?
    @Environment(AppRouter.self) private var router

    enum AuthTab: String, CaseIterable {
        case login    = "Têketin"
        case register = "Qeydkirin"
    }

    enum AuthField: Hashable {
        case email, password, confirmPassword
    }

    var body: some View {
        ZStack {
            Color("AppBackground")
                .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    // MARK: Logo / Header
                    VStack(spacing: 8) {
                        Image(systemName: "bird.fill")
                            .font(.system(size: 64))
                            .foregroundStyle(
                                LinearGradient(
                                    colors: [Color(hex: "#F5A623"), Color(hex: "#D4891C")],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                        Text("KURDLINGO")
                            .font(.system(size: 28, weight: .black))
                            .foregroundColor(Color(hex: "#3C3C3C"))
                    }
                    .padding(.top, 48)

                    // MARK: Segmented Picker
                    Picker("Mod", selection: $selectedTab) {
                        ForEach(AuthTab.allCases, id: \.self) { tab in
                            Text(tab.rawValue).tag(tab)
                        }
                    }
                    .pickerStyle(.segmented)
                    .padding(.horizontal)

                    // MARK: Form
                    VStack(spacing: 16) {
                        kurdishTextField(
                            title: "E-name",
                            text: $viewModel.email,
                            field: .email,
                            keyboard: .emailAddress,
                            isSecure: false
                        )

                        kurdishTextField(
                            title: "Şîfre",
                            text: $viewModel.password,
                            field: .password,
                            keyboard: .default,
                            isSecure: true
                        )

                        if selectedTab == .register {
                            kurdishTextField(
                                title: "Şîfreyê Dubare Bike",
                                text: $viewModel.confirmPassword,
                                field: .confirmPassword,
                                keyboard: .default,
                                isSecure: true
                            )
                        }
                    }
                    .padding(.horizontal)

                    // MARK: Error
                    if let error = viewModel.errorMessage {
                        Text(error)
                            .font(.footnote)
                            .foregroundColor(.red)
                            .multilineTextAlignment(.center)
                            .padding(.horizontal)
                    }

                    // MARK: Submit
                    PrimaryButton(
                        label: selectedTab == .login ? "Têketin" : "Qeydkirin",
                        isLoading: viewModel.isLoading
                    ) {
                        Task {
                            focusedField = nil
                            if selectedTab == .login {
                                await viewModel.login()
                            } else {
                                await viewModel.register()
                            }
                        }
                    }
                    .padding(.horizontal)

                    Spacer(minLength: 40)
                }
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                CharPickerBar(focusedField: $focusedField)
                Spacer()
                Button("Biqedîne") { focusedField = nil }
            }
        }
        .onChange(of: viewModel.isAuthenticated) { _, authenticated in
            if authenticated {
                router.navigate(to: .skillTree)
            }
        }
    }

    @ViewBuilder
    private func kurdishTextField(
        title: String,
        text: Binding<String>,
        field: AuthField,
        keyboard: UIKeyboardType,
        isSecure: Bool
    ) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(Color(hex: "#3C3C3C"))

            Group {
                if isSecure {
                    SecureField(title, text: text)
                } else {
                    TextField(title, text: text)
                        .keyboardType(keyboard)
                        .autocorrectionDisabled()
                        .textInputAutocapitalization(.never)
                }
            }
            .focused($focusedField, equals: field)
            .padding(14)
            .background(Color.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(
                        focusedField == field
                            ? Color(hex: "#F5A623")
                            : Color.gray.opacity(0.2),
                        lineWidth: focusedField == field ? 2 : 1
                    )
            )
        }
    }
}

#Preview {
    AuthView()
        .environment(AppRouter())
}
