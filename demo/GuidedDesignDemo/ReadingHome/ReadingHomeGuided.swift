import SwiftUI
import UIKit

/// Reading-tracker home. Approved direction: Reading home R1, option C
/// (design/reading-home-proposal-r1.md, design/DECISIONS.md).
struct ReadingHomeGuided: View {
    private let today = ReadingToday.sample

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("Today")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Palette.ink)
                    .accessibilityAddTraits(.isHeader)
                GoalSection(today: today)
                    .padding(.top, 24)
                Divider().padding(.vertical, 24)
                BookSection(book: today.book)
                Divider().padding(.vertical, 24)
                StreakLabel(days: today.streakDays)
            }
            .padding(.horizontal, 20)
            .padding(.top, 8)
        }
        .background(Palette.surface)
        .safeAreaInset(edge: .bottom) { LogBar() }
    }
}

// MARK: - Sample data

private struct ReadingToday {
    struct Book {
        let title: String
        let author: String
        let page: Int
        let pages: Int
        var fraction: Double { pages > 0 ? min(1, Double(page) / Double(pages)) : 0 }
    }

    let goalMinutes: Int
    let doneMinutes: Int
    let book: Book
    let streakDays: Int

    var remainingMinutes: Int { max(0, goalMinutes - doneMinutes) }
    var isGoalMet: Bool { doneMinutes >= goalMinutes }
    var goalFraction: Double { goalMinutes > 0 ? min(1, Double(doneMinutes) / Double(goalMinutes)) : 0 }

    static let sample = ReadingToday(
        goalMinutes: 30,
        doneMinutes: 18,
        book: Book(title: "The Left Hand of Darkness", author: "Ursula K. Le Guin", page: 142, pages: 320),
        streakDays: 6
    )
}

// MARK: - Tokens (H3)

private enum Palette {
    static let surface = dynamic(light: 0xF7F5F0, dark: 0x161513)
    static let raised = dynamic(light: 0xFFFFFF, dark: 0x22211E)
    static let ink = dynamic(light: 0x1C1B18, dark: 0xF2EFE8)
    static let secondaryInk = dynamic(light: 0x6B675F, dark: 0xA39E94)
    static let accent = dynamic(light: 0xB4532A, dark: 0xE0784B)
    /// Text and icons on `accent`.
    static let onAccent = dynamic(light: 0xFFFFFF, dark: 0x1C1B18)
    /// Unfilled part of a progress bar: ink at 10 %.
    static let track = ink.opacity(0.10)

    private static func dynamic(light: UInt32, dark: UInt32) -> Color {
        Color(uiColor: UIColor { traits in
            UIColor(rgb: traits.userInterfaceStyle == .dark ? dark : light)
        })
    }
}

private extension UIColor {
    convenience init(rgb: UInt32) {
        self.init(red: CGFloat((rgb >> 16) & 0xFF) / 255,
                  green: CGFloat((rgb >> 8) & 0xFF) / 255,
                  blue: CGFloat(rgb & 0xFF) / 255,
                  alpha: 1)
    }
}

// MARK: - Goal (H1 = C, H6, H8)

private struct GoalSection: View {
    let today: ReadingToday
    @ScaledMetric(relativeTo: .largeTitle) private var numberSize: CGFloat = 72

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            // H8: at large text sizes "of 30 min" moves under the number instead of wrapping beside it.
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .firstTextBaseline, spacing: 6) {
                    number
                    goalUnit
                }
                VStack(alignment: .leading, spacing: 0) {
                    number
                    goalUnit
                }
            }
            ProgressBar(fraction: today.goalFraction, height: 8)
                .padding(.top, 8)
            statusLine
                .font(.subheadline)
                .foregroundStyle(Palette.secondaryInk)
                .padding(.top, 8)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Today’s goal")
        .accessibilityValue(accessibilityValue)
    }

    private var number: some View {
        Text("\(today.doneMinutes)")
            .font(.system(size: numberSize, weight: .bold, design: .rounded))
            .monospacedDigit()
            .foregroundStyle(Palette.ink)
    }

    private var goalUnit: some View {
        Text("of \(today.goalMinutes) min")
            .font(.title3)
            .foregroundStyle(Palette.secondaryInk)
    }

    @ViewBuilder private var statusLine: some View {
        if today.isGoalMet {
            Label {
                Text("Goal met")
            } icon: {
                Image(systemName: "checkmark.circle.fill").foregroundStyle(Palette.accent)
            }
        } else {
            Text("^[\(today.remainingMinutes) minute](inflect: true) to go")
        }
    }

    private var accessibilityValue: Text {
        today.isGoalMet
            ? Text("\(today.doneMinutes) of \(today.goalMinutes) minutes. Goal met")
            : Text("\(today.doneMinutes) of \(today.goalMinutes) minutes. ^[\(today.remainingMinutes) minute](inflect: true) to go")
    }
}

// MARK: - Book (H4)

private struct BookSection: View {
    let book: ReadingToday.Book

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Currently reading")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Palette.secondaryInk)
                .padding(.bottom, 4)
            Text(book.title)
                .font(.system(.title3, design: .serif).weight(.semibold))
                .foregroundStyle(Palette.ink)
            Text(book.author)
                .font(.subheadline)
                .foregroundStyle(Palette.secondaryInk)
            ProgressBar(fraction: book.fraction, height: 4)
                .padding(.top, 12)
            Text("Page \(book.page) of \(book.pages)")
                .font(.footnote)
                .monospacedDigit()
                .foregroundStyle(Palette.secondaryInk)
                .padding(.top, 4)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Streak (H5)

private struct StreakLabel: View {
    let days: Int

    var body: some View {
        Label {
            Text("\(days)-day streak").foregroundStyle(Palette.ink)
        } icon: {
            Image(systemName: "flame.fill").foregroundStyle(Palette.accent)
        }
        .font(.subheadline.weight(.semibold))
        .monospacedDigit()
    }
}

// MARK: - Progress bar

private struct ProgressBar: View {
    let fraction: Double
    let height: CGFloat

    var body: some View {
        Capsule()
            .fill(Palette.track)
            .frame(height: height)
            .overlay(alignment: .leading) {
                GeometryReader { geo in
                    Capsule()
                        .fill(Palette.accent)
                        .frame(width: geo.size.width * fraction)
                }
            }
            .accessibilityHidden(true) // The text beside each bar carries the value.
    }
}

// MARK: - Log button (H2, H7)

private struct LogBar: View {
    var body: some View {
        Button {
            // Empty for now: the log flow is not defined yet (product decision, R1).
        } label: {
            Label("Log reading session", systemImage: "plus")
        }
        .buttonStyle(LogButtonStyle())
        .padding(.horizontal, 20)
        .padding(.top, 12)
        .padding(.bottom, 8)
        .background(Palette.surface)
    }
}

private struct LogButtonStyle: ButtonStyle {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    func makeBody(configuration: Configuration) -> some View {
        let pressed = configuration.isPressed
        configuration.label
            .font(.headline)
            .foregroundStyle(Palette.onAccent)
            .frame(maxWidth: .infinity, minHeight: 52)
            .background(Palette.accent, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .scaleEffect(pressed && !reduceMotion ? 0.97 : 1)
            .opacity(pressed && reduceMotion ? 0.85 : 1)
            .animation(pressed ? .easeOut(duration: 0.055) : .spring(duration: 0.3, bounce: 0.2), value: pressed)
    }
}
