import SwiftUI

@main
struct DeskPilotApp: App {
    @StateObject private var store = DeskPilotStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(store)
                .preferredColorScheme(.dark)
        }
    }
}
