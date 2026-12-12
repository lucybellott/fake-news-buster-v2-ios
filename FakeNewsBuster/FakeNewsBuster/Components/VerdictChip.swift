import SwiftUI

struct VerdictChip: View {
    let verdict: Verdict

    var body: some View {
        Label(verdict.label, systemImage: verdict.symbol)
            .font(.caption.weight(.semibold))
            .foregroundStyle(verdict.chipTextColor)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(verdict.chipFill, in: .capsule)
    }
}

#Preview {
    VStack(alignment: .leading, spacing: 8) {
        VerdictChip(verdict: .supported)
        VerdictChip(verdict: .mixed)
        VerdictChip(verdict: .contradicted)
        VerdictChip(verdict: .insufficient)
    }
    .padding()
}
