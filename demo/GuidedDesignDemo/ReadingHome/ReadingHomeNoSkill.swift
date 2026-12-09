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
    static let screenPadding: CGFloat = 20
    static let sectionSpacing: CGFloat = 16
    static let cardPadding: CGFloat = 20
    static let cardRadius: CGFloat = 22
    static let ringSize: CGFloat = 112
    static let ringLineWidth: CGFloat = 12
    static let coverSize = CGSize(width: 72, height: 108)
}

private extension Color {
    static let readingAccent = Color(red: 0.84, green: 0.42, blue: 0.24)
    static let streakAccent = Color(red: 0.93, green: 0.58, blue: 0.16)
}

// MARK: - Root view

struct ReadingHomeNoSkill: View {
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
                VStack(alignment: .leading, spacing: Metrics.sectionSpacing) {
                    GoalCard(minutesRead: minutesRead, goalMinutes: Sample.goalMinutes)
                    CurrentBookCard(book: book)
                    StreakCard(days: Sample.streakDays)
                }
                .padding(.horizontal, Metrics.screenPadding)
                .padding(.top, 8)
                .padding(.bottom, 24)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("Today")
            .safeAreaInset(edge: .bottom) {
                LogSessionButton { isLoggingSession = true }
                    .padding(.horizontal, Metrics.screenPadding)
                    .padding(.top, 12)
                    .padding(.bottom, 8)
                    .background(.bar)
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

// MARK: - Card container

private struct Card<Content: View>: View {
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(Metrics.cardPadding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                Color(.secondarySystemGroupedBackground),
                in: RoundedRectangle(cornerRadius: Metrics.cardRadius, style: .continuous)
            )
    }
}

private struct CardLabel: View {
    let text: String

    var body: some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(.secondary)
    }
}

// MARK: - Daily goal

private struct GoalCard: View {
    let minutesRead: Int
    let goalMinutes: Int

    private var progress: Double {
        guard goalMinutes > 0 else { return 0 }
        return min(Double(minutesRead) / Double(goalMinutes), 1)
    }

    private var minutesLeft: Int { max(goalMinutes - minutesRead, 0) }

    var body: some View {
        Card {
            HStack(spacing: 20) {
                VStack(alignment: .leading, spacing: 6) {
                    CardLabel(text: "Daily goal")
                    HStack(alignment: .firstTextBaseline, spacing: 4) {
                        Text("\(minutesRead)")
                            .font(.system(.largeTitle, design: .rounded, weight: .bold))
                            .contentTransition(.numericText())
                        Text("/ \(goalMinutes) min")
                            .font(.title3.weight(.medium))
                            .foregroundStyle(.secondary)
                    }
                    Text(minutesLeft == 0 ? "Goal reached. Nice work." : "\(minutesLeft) minutes to go")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
                ProgressRing(progress: progress)
                    .frame(width: Metrics.ringSize, height: Metrics.ringSize)
            }
        }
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
                .stroke(Color.readingAccent.opacity(0.15), lineWidth: Metrics.ringLineWidth)
            Circle()
                .trim(from: 0, to: progress)
                .stroke(
                    Color.readingAccent,
                    style: StrokeStyle(lineWidth: Metrics.ringLineWidth, lineCap: .round)
                )
                .rotationEffect(.degrees(-90))
                .animation(.smooth, value: progress)
            Text(progress, format: .percent.precision(.fractionLength(0)))
                .font(.system(.headline, design: .rounded))
                .monospacedDigit()
        }
    }
}

// MARK: - Current book

private struct CurrentBookCard: View {
    let book: Book

    var body: some View {
        Card {
            VStack(alignment: .leading, spacing: 16) {
                CardLabel(text: "Currently reading")
                HStack(alignment: .top, spacing: 16) {
                    BookCover(title: book.title)
                    VStack(alignment: .leading, spacing: 4) {
                        Text(book.title)
                            .font(.headline)
                            .fixedSize(horizontal: false, vertical: true)
                        Text(book.author)
                            .font(.subheadline)
                            .foregroundStyle(.secondary)
                        Spacer(minLength: 12)
                        Text("\(book.pagesLeft) pages left")
                            .font(.footnote)
                            .foregroundStyle(.secondary)
                    }
                }
                VStack(alignment: .leading, spacing: 8) {
                    ProgressView(value: book.fractionRead)
                        .tint(.readingAccent)
                    HStack {
                        Text("Page \(book.currentPage) of \(book.pageCount)")
                        Spacer()
                        Text(book.fractionRead, format: .percent.precision(.fractionLength(0)))
                    }
                    .font(.footnote.weight(.medium))
                    .monospacedDigit()
                    .foregroundStyle(.secondary)
                }
            }
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("Currently reading \(book.title) by \(book.author)")
        .accessibilityValue("Page \(book.currentPage) of \(book.pageCount)")
    }
}

private struct BookCover: View {
    let title: String

    var body: some View {
        RoundedRectangle(cornerRadius: 6, style: .continuous)
            .fill(
                LinearGradient(
                    colors: [Color(red: 0.22, green: 0.30, blue: 0.42), Color(red: 0.12, green: 0.16, blue: 0.24)],
                    startPoint: .top,
                    endPoint: .bottom
                )
            )
            .overlay(alignment: .bottomLeading) {
                Text(title)
                    .font(.system(size: 10, weight: .semibold, design: .serif))
                    .foregroundStyle(.white.opacity(0.9))
                    .lineLimit(4)
                    .padding(8)
            }
            .frame(width: Metrics.coverSize.width, height: Metrics.coverSize.height)
            .shadow(color: .black.opacity(0.15), radius: 4, y: 2)
            .accessibilityHidden(true)
    }
}

// MARK: - Streak

private struct StreakCard: View {
    let days: Int

    var body: some View {
        Card {
            HStack(spacing: 16) {
                Image(systemName: "flame.fill")
                    .font(.title2)
                    .foregroundStyle(Color.streakAccent)
                    .frame(width: 44, height: 44)
                    .background(Color.streakAccent.opacity(0.15), in: Circle())
                VStack(alignment: .leading, spacing: 2) {
                    Text("\(days)-day streak")
                        .font(.headline)
                    Text("Read today to keep it going")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                Spacer(minLength: 0)
            }
        }
        .accessibilityElement(children: .combine)
    }
}

// MARK: - Log session

private struct LogSessionButton: View {
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Label("Log reading session", systemImage: "plus")
                .font(.headline)
                .frame(maxWidth: .infinity, minHeight: 34)
        }
        .buttonStyle(.borderedProminent)
        .buttonBorderShape(.capsule)
        .controlSize(.large)
        .tint(.readingAccent)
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
    ReadingHomeNoSkill()
}
