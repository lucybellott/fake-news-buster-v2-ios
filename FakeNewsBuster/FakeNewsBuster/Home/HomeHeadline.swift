import SwiftUI

struct HomeHeadline: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("Check it before you share it.")
                .font(.title2.bold())
                .foregroundStyle(.ink)
            Text("Paste it here and see what holds up, and why.")
                .font(.subheadline)
                .foregroundStyle(.muted)
        }
        .multilineTextAlignment(.center)
        .padding(.top, 24)
    }
}

#Preview {
    HomeHeadline()
        .padding()
}
