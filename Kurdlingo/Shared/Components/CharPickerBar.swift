import SwiftUI
import UIKit

/// A toolbar row of Kurmanji special-character buttons that insert characters
/// at the current cursor position in the focused text field.
struct CharPickerBar<F: Hashable>: View {
    @Binding var focusedField: F?

    private let specialChars: [(String, String)] = [
        ("\u{00EA}", "\u{00CA}"),   // ê / Ê
        ("\u{00EE}", "\u{00CE}"),   // î / Î
        ("\u{00FB}", "\u{00DB}"),   // û / Û
        ("\u{00E7}", "\u{00C7}"),   // ç / Ç
        ("\u{015F}", "\u{015E}")    // ş / Ş
    ]

    var body: some View {
        HStack(spacing: 4) {
            ForEach(specialChars, id: \.0) { lower, upper in
                Button {
                    insertCharacter(lower)
                } label: {
                    Text(lower)
                        .font(.system(size: 17, weight: .medium))
                        .frame(minWidth: 40, minHeight: 36)
                        .background(
                            RoundedRectangle(cornerRadius: 8)
                                .fill(Color(hex: "#F5A623").opacity(0.15))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 8)
                                        .stroke(Color(hex: "#F5A623").opacity(0.4), lineWidth: 1)
                                )
                        )
                        .foregroundColor(Color(hex: "#D4891C"))
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.horizontal, 4)
    }

    // MARK: - Character Insertion

    private func insertCharacter(_ char: String) {
        guard let windowScene = UIApplication.shared.connectedScenes
            .compactMap({ $0 as? UIWindowScene })
            .first,
              let window = windowScene.windows.first,
              let responder = window.firstResponder as? UITextInput else {
            // Fallback: use UIPasteboard + sendAction (older method)
            UIPasteboard.general.string = char
            UIApplication.shared.sendAction(
                #selector(UIResponder.paste(_:)),
                to: nil, from: nil, for: nil
            )
            return
        }

        // Insert at current cursor position using UITextInput protocol
        if let range = responder.selectedTextRange {
            responder.replace(range, withText: char)
        }
    }
}

// MARK: - UIWindow extension to find first responder

private extension UIWindow {
    var firstResponder: UIResponder? {
        return findFirstResponder(in: self)
    }

    private func findFirstResponder(in view: UIView) -> UIResponder? {
        if view.isFirstResponder { return view }
        for subview in view.subviews {
            if let responder = findFirstResponder(in: subview) {
                return responder
            }
        }
        return nil
    }
}

#Preview {
    struct PreviewWrapper: View {
        @State private var text = ""
        @State private var focused: Bool? = nil
        @FocusState private var isFocused: Bool

        var body: some View {
            VStack {
                TextField("Tîpên Kurmancî binivîse...", text: $text)
                    .focused($isFocused)
                    .padding()
                    .background(Color.white)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
                    .padding()

                CharPickerBar(focusedField: $focused)
                    .padding()
                    .background(Color(hex: "#FFF8EE"))
            }
        }
    }
    return PreviewWrapper()
}
