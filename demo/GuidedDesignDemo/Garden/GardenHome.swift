import SwiftUI

/// Home screen. Approved and frozen (see DECISIONS.md).
struct GardenHome: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 24) {
            VStack(alignment: .leading, spacing: 6) {
                Text("Tuesday")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(Theme.secondaryInk)
                Text("3 plants need water")
                    .font(.largeTitle.bold())
                    .foregroundStyle(Theme.ink)
            }
            VStack(spacing: 0) {
                PlantRow(name: "Monstera", detail: "Last watered 8 days ago")
                Divider().padding(.leading, 16)
                PlantRow(name: "Fiddle-leaf fig", detail: "Last watered 6 days ago")
                Divider().padding(.leading, 16)
                PlantRow(name: "Snake plant", detail: "Last watered 21 days ago")
            }
            .background(Theme.raised, in: RoundedRectangle(cornerRadius: Theme.radius, style: .continuous))
            Spacer()
            Button("Water all three") {}
                .buttonStyle(PrimaryButtonStyle())
        }
        .padding(20)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
        .background(Theme.surface)
    }
}

private struct PlantRow: View {
    let name: String
    let detail: String
    var body: some View {
        VStack(alignment: .leading, spacing: 2) {
            Text(name).font(.body.weight(.semibold)).foregroundStyle(Theme.ink)
            Text(detail).font(.subheadline).foregroundStyle(Theme.secondaryInk)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
    }
}
