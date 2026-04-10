import SwiftUI

@main
struct MolinWidgetApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

struct ContentView: View {
    @State private var showChat = false

    var body: some View {
        if showChat {
            MolinChatView(onClose: { showChat = false })
        } else {
            HomeScreen(onOpenChat: { showChat = true })
        }
    }
}

struct HomeScreen: View {
    var onOpenChat: () -> Void

    var body: some View {
        ZStack {
            Color(.systemBackground)
                .ignoresSafeArea()

            Button(action: onOpenChat) {
                Label("Open Chat", systemImage: "message.fill")
                    .font(.headline)
                    .padding(.horizontal, 24)
                    .padding(.vertical, 14)
                    .background(Color.accentColor)
                    .foregroundColor(.white)
                    .clipShape(Capsule())
            }
        }
    }
}
