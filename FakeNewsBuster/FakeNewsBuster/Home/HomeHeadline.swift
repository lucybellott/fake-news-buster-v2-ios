import SwiftUI

struct HomeHeadline: View {
    var body: some View {
        VStack(spacing: 12) {
            Text("What do you want to check?")
                .font(.title2.bold())
                .foregroundStyle(.ink)
            Text("A post, a quote or a whole article. See what holds up, with sources.")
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
