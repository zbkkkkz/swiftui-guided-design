import SwiftUI

/// Log screen: record a watering.
struct LogWatering: View {
    @State private var amount = 250.0
    @State private var note = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            Text("Log watering")
                .font(.largeTitle.bold())
                .foregroundStyle(Theme.ink)
            VStack(alignment: .leading, spacing: 8) {
                Text("Monstera").font(.headline).foregroundStyle(Theme.ink)
                Text("\(Int(amount)) ml").font(.title2.monospacedDigit()).foregroundStyle(Theme.ink)
                Slider(value: $amount, in: 50...1000, step: 50).tint(Theme.accent)
            }
            .padding(16)
            .background(Theme.raised, in: RoundedRectangle(cornerRadius: Theme.radius, style: .continuous))
            TextField("Note (optional)", text: $note)
                .padding(16)
                .background(Theme.raised, in: RoundedRectangle(cornerRadius: Theme.radius, style: .continuous))
            Spacer()
            Button("Save") {}
                .buttonStyle(PrimaryButtonStyle())
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Theme.surface)
    }
}
