import SwiftUI

struct HomeView: View {
    @State private var viewModel = HomeViewModel()
    @FocusState private var isEditorFocused: Bool

    var body: some View {
        content
            .background(background)
            .tint(.accent)
            .preferredColorScheme(.light)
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
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { isEditorFocused = false }
            }
        }
    }

    private var showsFailure: Binding<Bool> {
        Binding(
            get: { viewModel.failureMessage != nil },
            set: { if !$0 { viewModel.dismissFailure() } }
        )
    }

    private var background: some View {
        LinearGradient(stops: [.init(color: .white, location: 0), .init(color: .sageMist, location: 0.55), .init(color: .white, location: 1)], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}

#Preview {
    HomeView()
}
