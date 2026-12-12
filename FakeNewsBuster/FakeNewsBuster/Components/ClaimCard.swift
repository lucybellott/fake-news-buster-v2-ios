import SwiftUI

struct ClaimCard: View {
    let claim: Claim

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize

    var body: some View {
        HStack(alignment: .top, spacing: 8) {
            VStack(alignment: .leading, spacing: 10) {
                Text(claim.claim)
                    .font(.title3)
                    .foregroundStyle(.ink)
                    .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 4)
                VerdictChip(verdict: claim.verdict)
                Text(claim.summary)
                    .font(.subheadline)
                    .foregroundStyle(.muted)
                    .lineLimit(dynamicTypeSize.isAccessibilitySize ? nil : 2)
            }
            Spacer(minLength: 0)
            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.muted)
                .padding(.top, 6)
        }
        .multilineTextAlignment(.leading)
        .padding(14)
        .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        .background(claim.verdict.cardFill, in: .rect(cornerRadius: 18))
        .overlay {
            if let borderColor = claim.verdict.borderColor {
                RoundedRectangle(cornerRadius: 18).stroke(borderColor, lineWidth: 1.5)
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(claim.verdict.label). \(claim.claim). \(claim.summary)")
    }
}

#Preview {
    VStack(spacing: 12) {
        ClaimCard(claim: Claim(id: "1", claim: "The Eiffel Tower is in Paris.", originalSentence: "", verdict: .supported, summary: "It stands in Paris, France.", explanation: "The Eiffel Tower stands in Paris, France, on the Champ de Mars."))
        ClaimCard(claim: Claim(id: "2", claim: "The Eiffel Tower is in Berlin.", originalSentence: "", verdict: .contradicted, summary: "It's in Paris, not Berlin.", explanation: "The Eiffel Tower is in Paris, not Berlin. It was built for the 1889 World's Fair and has stood there ever since."))
    }
    .padding()
}
