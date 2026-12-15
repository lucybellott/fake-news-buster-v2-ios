import SwiftUI
import SwiftData

struct HistoryView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: \SavedClaim.date, order: .reverse) private var items: [SavedClaim]
    @State private var searchText = ""
    @State private var selectedClaim: Claim?

    private enum Period: String, CaseIterable {
        case today = "Today"
        case lastWeek = "Previous 7 days"
        case earlier = "Earlier"
    }

    private var visibleItems: [SavedClaim] {
        guard !searchText.isEmpty else { return items }
        return items.filter { $0.text.localizedCaseInsensitiveContains(searchText) }
    }

    var body: some View {
        content
            .background(.sageBackground)
            .navigationTitle("History")
            .navigationBarTitleDisplayMode(.large)
            .searchable(text: $searchText)
            .sheet(item: $selectedClaim) { ClaimDetailsView(claim: $0) }
    }

    @ViewBuilder
    private var content: some View {
        if items.isEmpty {
            ContentUnavailableView("No history yet", systemImage: "clock", description: Text("The claims you check will show up here."))
        } else if visibleItems.isEmpty {
            ContentUnavailableView.search(text: searchText)
        } else {
            list
        }
    }

    private var list: some View {
        List {
            ForEach(Period.allCases, id: \.self) { period in
                let group = visibleItems.filter { self.period(for: $0.date) == period }
                if !group.isEmpty {
                    Section(period.rawValue) {
                        ForEach(group) { item in
                            Button { selectedClaim = item.claim } label: { HistoryRow(item: item) }
                                .buttonStyle(.plain)
                                .accessibilityHint("Shows details")
                        }
                        .onDelete { offsets in offsets.forEach { modelContext.delete(group[$0]) } }
                    }
                }
            }
        }
        .scrollContentBackground(.hidden)
    }

    private func period(for date: Date) -> Period {
        let calendar = Calendar.current
        if calendar.isDateInToday(date) { return .today }
        let weekAgo = calendar.date(byAdding: .day, value: -7, to: .now) ?? .distantPast
        return date > weekAgo ? .lastWeek : .earlier
    }
}

#Preview {
    let container = try! ModelContainer(for: SavedClaim.self, configurations: ModelConfiguration(isStoredInMemoryOnly: true))
    let samples: [(Verdict, String, TimeInterval)] = [
        (.supported, "Honey never spoils if stored properly.", 0),
        (.contradicted, "Goldfish have a three-second memory.", 0),
        (.mixed, "Chocolate is toxic to dogs.", -86_400 * 3),
        (.insufficient, "A claim from a month ago.", -86_400 * 30),
    ]
    for (index, sample) in samples.enumerated() {
        let claim = Claim(id: "\(index)", claim: sample.1, originalSentence: sample.1, verdict: sample.0, summary: "A short summary.", explanation: "A longer explanation.")
        container.mainContext.insert(SavedClaim(claim: claim, date: .now.addingTimeInterval(sample.2)))
    }
    return NavigationStack { HistoryView() }
        .modelContainer(container)
        .tint(.accent)
}
