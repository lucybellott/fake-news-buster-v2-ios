import SwiftUI

struct ClaimDetailsView: View {
    let claim: Claim

    @Environment(\.dismiss) private var dismiss
    @State private var showsFullQuote = false

    private var isLongQuote: Bool { claim.originalSentence.count > 120 }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    VerdictChip(verdict: claim.verdict)

                    Text(claim.claim)
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.ink)

                    section("Why") {
                        Text(claim.explanation)
                    }

                    section("In your text") {
                        Text(claim.originalSentence)
                            .italic()
                            .lineLimit(showsFullQuote ? nil : 3)
                        if isLongQuote {
                            Button(showsFullQuote ? "Show less" : "Show more") {
                                showsFullQuote.toggle()
                            }
                            .font(.subheadline)
                        }
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(20)
            }
            .background(.sageBackground)
            .navigationTitle("Details")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                }
            }
        }
        .presentationDetents([.medium, .large])
        .presentationDragIndicator(.visible)
    }

    private func section(_ title: String, @ViewBuilder content: () -> some View) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.muted)
            content()
                .font(.body)
                .foregroundStyle(.ink)
        }
    }
}

#Preview {
    ClaimDetailsView(claim: Claim(id: "1", claim: "The Eiffel Tower is in Berlin.", originalSentence: "Everyone knows the Eiffel Tower is in Berlin, and tourists line up there every summer to climb it.", verdict: .contradicted, summary: "It's in Paris, not Berlin.", explanation: "The Eiffel Tower is in Paris, not Berlin. It was built for the 1889 World's Fair and has stood there ever since."))
}
