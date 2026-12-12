import SwiftUI

extension Verdict {
    var symbol: String {
        switch self {
        case .supported: "checkmark"
        case .mixed: "circle.lefthalf.filled"
        case .contradicted: "xmark"
        case .insufficient: "questionmark"
        }
    }

    var cardFill: Color {
        switch self {
        case .supported: .supportedFill
        case .mixed: .mixedFill
        case .contradicted: .contradictedFill
        case .insufficient: .white
        }
    }

    var borderColor: Color? {
        switch self {
        case .supported: .supportedStrong
        case .mixed: .mixedStrong
        case .contradicted: .contradictedStrong
        case .insufficient: nil
        }
    }

    var chipFill: Color {
        borderColor ?? .insufficientChip
    }

    var chipTextColor: Color {
        switch self {
        case .supported, .contradicted: .white
        case .mixed, .insufficient: .ink
        }
    }
}
