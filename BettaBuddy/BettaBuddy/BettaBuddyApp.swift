import SwiftUI

@main
struct BettaBuddyApp: App {
    var body: some Scene {
        WindowGroup {
            TriviaListView()
                .tint(Color(red: 0.76, green: 0.46, blue: 0.88))
        }
    }
}
