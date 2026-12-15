import SwiftUI
import SwiftData

@main struct MyApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationStack {
                HomeView()
            }
            .tint(.accent)
            .preferredColorScheme(.light)
        }
        .modelContainer(for: SavedClaim.self)
    }
}
