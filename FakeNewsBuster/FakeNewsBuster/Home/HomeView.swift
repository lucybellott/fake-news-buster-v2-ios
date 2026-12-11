import SwiftUI

struct HomeView: View {
    private static let characterLimit = 20_000

    @State private var text = ""
    @FocusState private var isEditorFocused: Bool

    private var characterCount: Int { text.utf16.count }
    private var isTooLong: Bool { characterCount > Self.characterLimit }
    private var canCheck: Bool { !text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty && !isTooLong }

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                HomeHeader()
                HomeHeadline()
                ClaimEditor(text: $text, isFocused: $isEditorFocused, characterCount: characterCount, characterLimit: Self.characterLimit, isTooLong: isTooLong)
            }
            .padding(20)
        }
        .scrollDismissesKeyboard(.interactively)
        .safeAreaInset(edge: .bottom) {
            FactCheckButton(isEnabled: canCheck) { isEditorFocused = false }
        }
        .background(background)
        .toolbar {
            ToolbarItemGroup(placement: .keyboard) {
                Spacer()
                Button("Done") { isEditorFocused = false }
            }
        }
        .tint(.accent)
        .preferredColorScheme(.light)
    }

    private var background: some View {
        LinearGradient(stops: [.init(color: .white, location: 0), .init(color: .sageMist, location: 0.55), .init(color: .white, location: 1)], startPoint: .top, endPoint: .bottom)
            .ignoresSafeArea()
    }
}

#Preview {
    HomeView()
}
