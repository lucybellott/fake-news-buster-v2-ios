import SwiftUI

struct CheckingView: View {
    let onCancel: () -> Void

    var body: some View {
        VStack(spacing: 16) {
            ProgressView()
                .controlSize(.large)
            Text("Checking…")
                .font(.title2.bold())
                .foregroundStyle(.ink)
            Text("Separating factual statements from opinion.")
                .font(.subheadline)
                .foregroundStyle(.muted)
            Button("Cancel", action: onCancel)
                .buttonStyle(.bordered)
                .controlSize(.large)
                .padding(.top, 8)
        }
        .multilineTextAlignment(.center)
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}

#Preview {
    CheckingView {}
        .tint(.accent)
}
