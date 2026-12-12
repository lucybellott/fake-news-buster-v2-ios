import SwiftUI

struct HomeHeader: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(.detective)
                .resizable()
                .scaledToFit()
                .frame(width: 48, height: 48)
                .accessibilityHidden(true)
            Text("Fake News Buster")
                .font(.title2.weight(.heavy))
                .tracking(-0.5)
                .foregroundStyle(.buttonSage)
            Spacer()
        }
    }
}

#Preview {
    HomeHeader()
        .padding()
}
