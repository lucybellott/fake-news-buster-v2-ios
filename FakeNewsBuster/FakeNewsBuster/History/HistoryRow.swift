import SwiftUI

struct HistoryRow: View {
    let item: SavedClaim

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(item.text)
                .lineLimit(2)
            HStack {
                VerdictChip(verdict: item.verdict)
                Spacer()
                Text(item.date.formatted(date: Calendar.current.isDateInToday(item.date) ? .omitted : .abbreviated, time: .shortened))
                    .font(.footnote)
                    .foregroundStyle(.muted)
            }
        }
        .accessibilityElement(children: .combine)
    }
}
