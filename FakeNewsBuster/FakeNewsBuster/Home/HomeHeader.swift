import SwiftUI

struct HomeHeader: View {
    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "magnifyingglass")
                .font(.title2)
                .foregroundStyle(.white)
                .frame(width: 48, height: 48)
                .background(.buttonSage, in: .rect(cornerRadius: 12))
                .accessibilityHidden(true)
            Text("Fake News Buster")
                .font(.headline)
                .foregroundStyle(.ink)
            Spacer()
        }
    }
}

#Preview {
    HomeHeader()
        .padding()
}
