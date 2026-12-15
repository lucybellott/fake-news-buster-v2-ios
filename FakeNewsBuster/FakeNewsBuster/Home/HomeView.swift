import SwiftUI
import SwiftData

struct HomeView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var viewModel = HomeViewModel()
    @FocusState private var isEditorFocused: Bool

    var body: some View {
        content
            .background(.sageBackground)
            .onChange(of: viewModel.finishedExtraction) { _, extraction in
                guard let extraction, !extraction.claims.isEmpty else { return }
                extraction.claims.forEach { modelContext.insert(SavedClaim(claim: $0)) }
            }
            .navigationDestination(isPresented: showsResults) {
                ResultsView(extraction: viewModel.finishedExtraction)
            }
            .alert("Couldn't check this claim", isPresented: showsFailure) {
                Button("OK") {}
            } message: {
                Text(viewModel.failureMessage ?? "")
            }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isChecking {
            CheckingView(onCancel: viewModel.cancel)
        } else {
            form
        }
    }

    private var form: some View {
        ScrollView {
            VStack(spacing: 24) {
                HomeHeader()
                HomeHeadline()
                ClaimEditor(text: $viewModel.text, isFocused: $isEditorFocused, characterCount: viewModel.characterCount, characterLimit: HomeViewModel.characterLimit, isTooLong: viewModel.isTooLong)
            }
            .padding(20)
        }
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) {
            FactCheckButton(isEnabled: viewModel.canCheck) {
                isEditorFocused = false
                viewModel.check()
            }
        }
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                NavigationLink { HistoryView() } label: { Image(systemName: "line.3.horizontal") }
                    .accessibilityLabel("History")
            }
        }
    }

    private var showsFailure: Binding<Bool> {
        Binding(
            get: { viewModel.failureMessage != nil },
            set: { if !$0 { viewModel.dismissFailure() } }
        )
    }

    private var showsResults: Binding<Bool> {
        Binding(
            get: { viewModel.finishedExtraction != nil },
            set: { if !$0 { viewModel.dismissResults() } }
        )
    }
}

#Preview {
    NavigationStack {
        HomeView()
    }
    .tint(.accent)
    .modelContainer(for: SavedClaim.self, inMemory: true)
}
