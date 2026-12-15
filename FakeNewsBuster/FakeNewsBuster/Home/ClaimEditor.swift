import SwiftUI

struct ClaimEditor: View {
    @Binding var text: String
    var isFocused: FocusState<Bool>.Binding
    let characterCount: Int
    let characterLimit: Int
    let isTooLong: Bool

    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            TextEditor(text: $text)
                .focused(isFocused)
                .scrollContentBackground(.hidden)
                .accessibilityLabel("Claim to check")
                .overlay(alignment: .topLeading) { placeholder }
                .frame(height: 220)

            HStack {
                if !text.isEmpty {
                    Button("Clear", role: .destructive) { text = "" }
                        .buttonStyle(.bordered)
                        .buttonBorderShape(.capsule)
                }
                PasteButton(payloadType: String.self) { strings in
                    text = strings.joined(separator: "\n")
                }
                .labelStyle(.iconOnly)
                .buttonBorderShape(.capsule)
            }

            if !text.isEmpty { characterCounter }
        }
        .padding(14)
        .background(.white, in: .rect(cornerRadius: 24))
        .overlay { RoundedRectangle(cornerRadius: 24).stroke(.accent, lineWidth: 1) }
    }

    @ViewBuilder
    private var placeholder: some View {
        if text.isEmpty {
            Text("Type or paste a claim")
                .foregroundStyle(.muted)
                .padding(.horizontal, 5)
                .padding(.vertical, 8)
                .allowsHitTesting(false)
                .accessibilityHidden(true)
        }
    }

    private var characterCounter: some View {
        Text("\(isTooLong ? "Too long: " : "")\(characterCount.formatted()) / \(characterLimit.formatted())")
            .font(.caption)
            .foregroundStyle(isTooLong ? Color.red : Color.muted)
    }
}

#Preview {
    @Previewable @State var text = ""
    @Previewable @FocusState var isFocused: Bool

    ClaimEditor(text: $text, isFocused: $isFocused, characterCount: text.utf16.count, characterLimit: 20_000, isTooLong: false)
        .tint(.accent)
        .padding()
}
