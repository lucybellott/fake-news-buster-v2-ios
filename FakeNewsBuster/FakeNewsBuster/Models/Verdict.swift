enum Verdict: String, Codable {
    case supported, mixed, contradicted, insufficient

    var label: String {
        switch self {
        case .supported: "True"
        case .mixed: "Partly true"
        case .contradicted: "False"
        case .insufficient: "Not enough evidence"
        }
    }
}
