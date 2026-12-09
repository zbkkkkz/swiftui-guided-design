import SwiftUI

/// Showcase host. Launch with `-screen <id>` to open one screen directly,
/// which keeps simulator screenshots reproducible.
@main
struct DemoApp: App {
    var body: some Scene {
        WindowGroup {
            ScreenHost(requested: UserDefaults.standard.string(forKey: "screen"))
        }
    }
}

struct ScreenHost: View {
    let requested: String?

    var body: some View {
        if let requested, let entry = Showcase.entries.first(where: { $0.id == requested }) {
            entry.view()
        } else {
            NavigationStack {
                List(Showcase.entries) { entry in
                    NavigationLink(entry.title) { entry.view() }
                }
                .navigationTitle("Showcase")
            }
        }
    }
}

struct ShowcaseEntry: Identifiable {
    let id: String
    let title: String
    let view: () -> AnyView
}
