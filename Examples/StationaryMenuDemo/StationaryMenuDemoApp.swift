import StationaryMenu
import SwiftUI

@main
struct StationaryMenuDemoApp: App {
    var body: some Scene {
        WindowGroup {
            MenuComparison()
        }
    }
}

private struct MenuComparison: View {
    @State private var symbol = Symbol.star
    @State private var color = MenuColor.indigo

    var body: some View {
        VStack(spacing: 48) {
            Text("StationaryMenu")
                .font(.largeTitle.bold())
                .accessibilityAddTraits(.isHeader)

            HStack(alignment: .top, spacing: 16) {
                symbolMenu("Default", stationary: false)
                symbolMenu("Stationary", stationary: true)
            }

            VStack(spacing: 12) {
                colorRow("Default", stationary: false)
                colorRow("Stationary", stationary: true)

                Text("Tap anywhere on the Stationary row.")
                    .font(.footnote)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(24)
        .frame(maxWidth: 440)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }

    private func symbolMenu(_ title: String, stationary: Bool) -> some View {
        VStack(spacing: 14) {
            Menu {
                ForEach(Symbol.allCases, id: \.self) { item in
                    Button(item.rawValue, systemImage: item.image) {
                        symbol = item
                    }
                }
            } label: {
                Image(systemName: symbol.image)
                    .font(.system(size: 40))
                    .foregroundStyle(.white)
                    .frame(width: 96, height: 96)
                    .background(color.tint.gradient, in: .circle)
                    .contentShape(.circle)
                    .accessibilityLabel("\(title) menu")
                    .accessibilityValue(symbol.rawValue)
            }
            .stationaryMenu(stationary)
            .fixedSize()

            Text(title)
                .font(.headline)
        }
        .frame(maxWidth: .infinity)
    }

    private func colorRow(_ title: String, stationary: Bool) -> some View {
        HStack {
            Label(title, systemImage: "paintpalette.fill")
            Spacer()
            Picker("\(title) color", selection: $color) {
                ForEach(MenuColor.allCases, id: \.self) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .labelsHidden()
            .pickerStyle(.menu)
            .stationaryMenu(stationary)
        }
        .tint(color.tint)
        .padding(.horizontal, 20)
        .frame(minHeight: 60)
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 20))
        .menuActivationArea(stationary)
    }
}

private enum Symbol: String, CaseIterable {
    case star = "Star", heart = "Heart", moon = "Moon", bolt = "Bolt", leaf = "Leaf"

    var image: String { rawValue.lowercased() + ".fill" }
}

private enum MenuColor: String, CaseIterable {
    case indigo = "Indigo", blue = "Blue", green = "Green", orange = "Orange", pink = "Pink"

    var tint: Color {
        switch self {
        case .indigo: .indigo
        case .blue: .blue
        case .green: .green
        case .orange: .orange
        case .pink: .pink
        }
    }
}

#Preview {
    MenuComparison()
}
