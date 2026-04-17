import SwiftUI

struct PrimaryButton: View {
    let label: String
    var isLoading: Bool = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Text(label)
                    .font(.headline)
                    .fontWeight(.bold)
                    .foregroundColor(.white)
                    .opacity(isLoading ? 0 : 1)

                if isLoading {
                    ProgressView()
                        .tint(.white)
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 54)
            .background(
                Group {
                    if isLoading {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(hex: "#58CC02").opacity(0.6))
                    } else {
                        RoundedRectangle(cornerRadius: 16)
                            .fill(Color(hex: "#58CC02"))
                            .shadow(color: Color(hex: "#58CC02").opacity(0.4), radius: 8, x: 0, y: 4)
                    }
                }
            )
        }
        .buttonStyle(.plain)
        .disabled(isLoading)
    }
}

#Preview {
    VStack(spacing: 16) {
        PrimaryButton(label: "Têketin") {}
        PrimaryButton(label: "Tê barkirin...", isLoading: true) {}
    }
    .padding()
    .background(Color(hex: "#FFF8EE"))
}
