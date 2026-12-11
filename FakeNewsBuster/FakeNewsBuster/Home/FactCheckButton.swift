import SwiftUI

struct FactCheckButton: View {
    let isEnabled: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text("Fact check")
                .frame(maxWidth: .infinity)
        }
        .buttonStyle(.glassProminent)
        .tint(.buttonSage)
        .controlSize(.large)
        .disabled(!isEnabled)
        .padding(.horizontal, 20)
        .padding(.vertical, 8)
    }
}

#Preview {
    FactCheckButton(isEnabled: true) {}
}
