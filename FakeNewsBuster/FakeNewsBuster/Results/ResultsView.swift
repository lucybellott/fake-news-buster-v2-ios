import SwiftUI

struct ResultsView: View {
    let extraction: Extraction?

    @State private var selectedClaim: Claim?

    private var claims: [Claim] { extraction?.claims ?? [] }

    var body: some View {
        content
            .background(.sageBackground)
            .navigationTitle("Results")
            .navigationBarTitleDisplayMode(.large)
            .sheet(item: $selectedClaim) { ClaimDetailsView(claim: $0) }
    }

    @ViewBuilder
    private var content: some View {
        if claims.isEmpty {
            ContentUnavailableView("No claims found", systemImage: "text.magnifyingglass", description: Text("We couldn't find any factual statements to check."))
        } else {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 12) {
                    Text("We checked \(claims.count) \(claims.count == 1 ? "statement" : "statements").")
                        .font(.subheadline)
                        .foregroundStyle(.muted)
                    ForEach(claims) { claim in
                        Button { selectedClaim = claim } label: { ClaimCard(claim: claim) }
                            .buttonStyle(.plain)
                            .accessibilityHint("Shows details")
                    }
                    if extraction?.hasOpinions == true {
                        Text("Personal opinions aren't fact-checked.")
                            .font(.subheadline)
                            .foregroundStyle(.muted)
                            .padding(.top, 4)
                    }
                }
                .padding(20)
            }
        }
    }
}

#Preview {
    NavigationStack {
        ResultsView(extraction: Extraction(claims: [
            Claim(id: "1", claim: "The Eiffel Tower is in Berlin.", originalSentence: "", verdict: .contradicted, summary: "It's in Paris, not Berlin.", explanation: "The Eiffel Tower is in Paris, not Berlin."),
            Claim(id: "2", claim: "Water boils at 100 degrees Celsius at sea level.", originalSentence: "", verdict: .supported, summary: "Boils at 100 °C at sea level.", explanation: "Water boils at 100 °C at standard sea-level pressure."),
        ], hasOpinions: true))
    }
}
