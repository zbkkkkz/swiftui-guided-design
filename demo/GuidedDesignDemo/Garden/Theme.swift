import SwiftUI

/// Shared design tokens and styles for the Garden screens.
enum Theme {
    static let ink = Color(red: 0.11, green: 0.13, blue: 0.11)
    static let secondaryInk = Color(red: 0.36, green: 0.40, blue: 0.36)
    static let surface = Color(red: 0.96, green: 0.96, blue: 0.93)
    static let raised = Color.white
    static let accent = Color(red: 0.20, green: 0.42, blue: 0.29)
    static let radius: CGFloat = 16
}

/// The app's primary button. Used on Home and on the Log screen.
struct PrimaryButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .font(.headline)
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Theme.accent, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(configuration.isPressed ? .easeOut(duration: 0.055) : .spring(duration: 0.3, bounce: 0.2),
                       value: configuration.isPressed)
    }
}
