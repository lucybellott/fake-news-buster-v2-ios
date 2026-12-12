import SwiftUI

extension ShapeStyle where Self == LinearGradient {
    static var sageBackground: LinearGradient {
        LinearGradient(stops: [.init(color: .white, location: 0), .init(color: .sageMist, location: 0.55), .init(color: .white, location: 1)], startPoint: .top, endPoint: .bottom)
    }
}
