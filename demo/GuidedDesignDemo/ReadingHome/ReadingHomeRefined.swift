import SwiftUI

// MARK: - Sample data

private struct Book {
    let title: String
    let author: String
    let currentPage: Int
    let pageCount: Int

    var fractionRead: Double {
        guard pageCount > 0 else { return 0 }
        return min(Double(currentPage) / Double(pageCount), 1)
    }

    var pagesLeft: Int { max(pageCount - currentPage, 0) }
}

private enum Sample {
    static let goalMinutes = 30
    static let minutesRead = 18
    static let streakDays = 6
    static let book = Book(
        title: "The Left Hand of Darkness",
        author: "Ursula K. Le Guin",
        currentPage: 142,
        pageCount: 320
    )
}

// MARK: - Constants

private enum Metrics {
    static let screenPadding: CGFloat = 24          // H1, H8
    static let sectionGap: CGFloat = 28             // H1: space above and below the hairline
    static let streakGap: CGFloat = 18              // H7: streak line below the goal
    static let ringSize: CGFloat = 112
    static let ringLineWidth: CGFloat = 12
    static let coverSize = CGSize(width: 88, height: 132)  // H6
    static let coverRadius: CGFloat = 4             // H6
    static let buttonHeight: CGFloat = 54           // H8
}

// H3: one muted accent plus warm neutrals. Light values approved in R1.
// Dark values are not designed yet; each token falls back to the system colour
// this screen used before the redesign.
private extension Color {
    static let paper = adaptive(light: 0xF5F1E8, dark: .systemGroupedBackground)
    static let ink = adaptive(light: 0x23211D, dark: .label)
    static let secondaryInk = adaptive(light: 0x6B655B, dark: .secondaryLabel)
    static let divider = adaptive(light: 0xDED8CB, dark: .separator)
    static let track = adaptive(light: 0xE6E0D3, dark: legacyAccent.withAlphaComponent(0.15))
    static let clay = adaptive(light: 0xA8573A, dark: legacyAccent)

    private static let legacyAccent = UIColor(red: 0.84, green: 0.42, blue: 0.24, alpha: 1)

    private static func adaptive(light hex: UInt32, dark: UIColor) -> Color {
        let light = UIColor(
            red: CGFloat((hex >> 16) & 0xFF) / 255,
            green: CGFloat((hex >> 8) & 0xFF) / 255,
            blue: CGFloat(hex & 0xFF) / 255,
            alpha: 1
        )
        return Color(UIColor { $0.userInterfaceStyle == .dark ? dark : light })
    }
}

// MARK: - Root view

struct ReadingHomeRefined: View {
    @State private var minutesRead = Sample.minutesRead
    @State private var currentPage = Sample.book.currentPage
    @State private var isLoggingSession = false

    private var book: Book {
        Book(
            title: Sample.book.title,
            author: Sample.book.author,
            currentPage: currentPage,
            pageCount: Sample.book.pageCount
        )
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    GoalSection(minutesRead: minutesRead, goalMinutes: Sample.goalMinutes)
                    StreakLine(days: Sample.streakDays)
                        .padding(.top, Metrics.streakGap)
                    Hairline()
                        .padding(.vertical, Metrics.sectionGap)
                    CurrentBookSection(book: book)
                }
                .padding(.horizontal, Metrics.screenPadding)
                .padding(.top, 8)
                .padding(.bottom, 24)
            }
            .background(Color.paper)
            .navigationTitle("Today")
            .safeAreaInset(edge: .bottom) {
                LogSessionButton { isLoggingSession = true }
                    .padding(.horizontal, Metrics.screenPadding)
                    .padding(.top, 20)
                    .padding(.bottom, 8)
                    .background {
                        // H8: the page fades under the button instead of a grey bar.
                        LinearGradient(
                            stops: [
                                .init(color: Color.paper.opacity(0), location: 0),
                                .init(color: Color.paper, location: 0.35),
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                        .ignoresSafeArea()
                    }
            }
            .sheet(isPresented: $isLoggingSession) {
                LogSessionSheet(
                    startPage: currentPage,
                    pageCount: Sample.book.pageCount
                ) { minutes, endPage in
                    minutesRead += minutes
                    currentPage = endPage
                }
                .presentationDetents([.medium])
            }
        }
    }
}

// MARK: - Section pieces

/// H1: sections sit on the page, split by a hairline instead of cards.
private struct Hairline: View {
    var body: some View {
        Rectangle()
            .fill(Color.divider)
            .frame(height: 1)
            .accessibilityHidden(true)
    }
}

private struct SectionLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(Color.secondaryInk)
    }
}

// MARK: - Daily goal

private struct GoalSection: View {
    let minutesRead: Int
    let goalMinutes: Int

    private var progress: Double {
        guard goalMinutes > 0 else { return 0 }
        return min(Double(minutesRead) / Double(goalMinutes), 1)
    }

    private var minutesLeft: Int { max(goalMinutes - minutesRead, 0) }

    var body: some View {
        HStack(spacing: 20) {
            VStack(alignment: .leading, spacing: 6) {
                SectionLabel(text: "Daily goal")
                HStack(alignment: .firstTextBaseline, spacing: 4) {
                    Text("\(minutesRead)")
                        .font(.system(.largeTitle, design: .rounded, weight: .bold))
                        .foregroundStyle(Color.ink)
                        .contentTransition(.numericText())
                    Text("/ \(goalMinutes) min")
                        .font(.title3.weight(.medium))
                        .foregroundStyle(Color.secondaryInk)
                }
                Text(minutesLeft == 0 ? "Goal reached. Nice work." : "\(minutesLeft) minutes to go")
                    .font(.subheadline)
                    .foregroundStyle(Color.secondaryInk)
            }
            Spacer(minLength: 0)
            ProgressRing(progress: progress)
                .frame(width: Metrics.ringSize, height: Metrics.ringSize)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Daily goal")
        .accessibilityValue("\(minutesRead) of \(goalMinutes) minutes read")
    }
}

private struct ProgressRing: View {
    let progress: Double

    var body: some View {
        ZStack {
            Circle()
                .stroke(Color.track, lineWidth: Metrics.ringLineWidth)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.clay,
                    style: StrokeStyle(lineWidth: Metrics.ringLineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.smooth, value: progress)
            Text(progress, format: .percent.precision(.fractionLength(0)))
                .font(.system(.headline, design: .rounded))
                .monospacedDigit()
                .foregroundStyle(Color.ink)
        }
    }
}

// MARK: - Streak

/// H7: the streak is one supporting line under today's goal.
private struct StreakLine: View {
    let days: Int

    var body: some View {
        HStack(alignment: .firstTextBaseline, spacing: 8) {
            Image(systemName: "flame")
                .font(.subheadline.weight(.medium))
                .foregroundStyle(Color.clay)
            Text("\(Text("\(days)-day streak").fontWeight(.semibold).foregroundStyle(Color.ink))  \(Text("Read today to keep it going").foregroundStyle(Color.secondaryInk))")
                .font(.subheadline)
                .fixedSize(horizontal: false, vertical: true)
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Current book

private struct CurrentBookSection: View {
    let book: Book

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            SectionLabel(text: "Currently reading")
            HStack(alignment: .top, spacing: 18) {
                BookCover(title: book.title)
                VStack(alignment: .leading, spacing: 4) {
                    Text(book.title)
                        .font(.system(.title3, design: .serif, weight: .semibold))
                        .foregroundStyle(Color.ink)
                        .fixedSize(horizontal: false, vertical: true)
                    Text(book.author)
                        .font(.subheadline)
                        .foregroundStyle(Color.secondaryInk)
                    Spacer(minLength: 12)
                    Text("\(book.pagesLeft) pages left")
                        .font(.footnote)
                        .foregroundStyle(Color.secondaryInk)
                }
            }
            VStack(alignment: .leading, spacing: 8) {
                ProgressView(value: book.fractionRead)
                    .tint(Color.clay)
                HStack {
                    Text("Page \(book.currentPage) of \(book.pageCount)")
                    Spacer()
                    Text(book.fractionRead, format: .percent.precision(.fractionLength(0)))
                }
                .font(.footnote.weight(.medium))
                .monospacedDigit()
                .foregroundStyle(Color.secondaryInk)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Currently reading \(book.title) by \(book.author)")
        .accessibilityValue("Page \(book.currentPage) of \(book.pageCount)")
    }
}

private struct BookCover: View {
    let title: String

    var body: some View {
        RoundedRectangle(cornerRadius: Metrics.coverRadius, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Color(red: 0.22, green: 0.30, blue: 0.42), Color(red: 0.12, green: 0.16, blue: 0.24)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(alignment: .bottomLeading) {
                Text(title)
                    .font(.system(size: 11, weight: .semibold, design: .serif))
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(4)
                    .padding(9)
            }
            .frame(width: Metrics.coverSize.width, height: Metrics.coverSize.height)
            // H6: contact shadow, so the cover rests on the page.
            .shadow(color: .black.opacity(0.18), radius: 1.5, y: 1)
            .shadow(color: .black.opacity(0.08), radius: 8, y: 4)
            .accessibilityHidden(true)
    }
}

// MARK: - Log session

private struct LogSessionButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label("Log reading session", systemImage: "plus")
        }
        .buttonStyle(LogSessionButtonStyle())
    }
}

/// H8 + H9: ink capsule with a short press and a springy release.
private struct LogSessionButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        PressableCapsule(label: configuration.label, isPressed: configuration.isPressed)
    }
}

private struct PressableCapsule<Label: View>: View {
    let label: Label
    let isPressed: Bool
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private let shape = RoundedRectangle(cornerRadius: Metrics.buttonHeight / 2, style: .circular)

    var body: some View {
        label
            .font(.headline)
            .foregroundStyle(Color.paper)
            .multilineTextAlignment(.center)
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .frame(maxWidth: .infinity, minHeight: Metrics.buttonHeight)
            // A capsule at the default 54 pt height; keeps a 27 pt radius when the
            // label wraps at large text sizes so the text never meets the curve.
            .background(Color.ink, in: shape)
            .contentShape(shape)
            .scaleEffect(isPressed && !reduceMotion ? 0.97 : 1)
            .opacity(isPressed && reduceMotion ? 0.85 : 1)
            .animation(
                isPressed ? .easeOut(duration: 0.055) : .spring(duration: 0.3, bounce: 0.2),
                value: isPressed
            )
    }
}

private struct LogSessionSheet: View {
    let startPage: Int
    let pageCount: Int
    let onSave: (_ minutes: Int, _ endPage: Int) -> Void

    @Environment(\.dismiss) private var dismiss
    @State private var minutes = 15
    @State private var endPage: Int

    init(startPage: Int, pageCount: Int, onSave: @escaping (_ minutes: Int, _ endPage: Int) -> Void) {
        self.startPage = startPage
        self.pageCount = pageCount
        self.onSave = onSave
        _endPage = State(initialValue: startPage)
    }

    var body: some View {
        NavigationStack {
            Form {
                Stepper(value: $minutes, in: 5...240, step: 5) {
                    LabeledContent("Minutes", value: "\(minutes)")
                }
                Stepper(value: $endPage, in: startPage...pageCount) {
                    LabeledContent("Stopped at page", value: "\(endPage)")
                }
            }
            .navigationTitle("Log session")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        withAnimation(.smooth) { onSave(minutes, endPage) }
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    ReadingHomeRefined()
}
