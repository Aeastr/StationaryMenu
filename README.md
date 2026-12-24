# StationaryMenu

Keep a SwiftUI menu or picker label in place while its menu opens. The label dims while the menu is visible. You can also make a larger parent view open the same menu without moving its anchor.

Add this folder as a local Swift package in Xcode and link the **StationaryMenu** library. It has no dependencies.

## A menu

```swift
import SwiftUI
import StationaryMenu

struct Actions: View {
    let duplicate: () -> Void

    var body: some View {
        Menu {
            Button("Duplicate", action: duplicate)
        } label: {
            Label("Actions", systemImage: "ellipsis.circle")
        }
        .stationaryMenu()
    }
}
```

## A picker with a larger tap area

```swift
import SwiftUI
import StationaryMenu

struct SortRow: View {
    @State private var sort = "Date"

    var body: some View {
        HStack {
            Text("Sort by")
            Spacer()
            Picker("Sort by", selection: $sort) {
                Text("Date").tag("Date")
                Text("Name").tag("Name")
            }
            .labelsHidden()
            .pickerStyle(.menu)
            .stationaryMenu()
        }
        .padding()
        .menuActivationArea()
    }
}
```

Apply `.menuActivationArea()` after sizing the parent. Its rectangular bounds, including any padding above the modifier, become tappable. The menu opens from the child. Use one stationary control per area and keep unrelated buttons outside it. A nested area has its own target.

Use `.stationaryMenu(false)` for the normal system presentation or `.menuActivationArea(false)` to turn off parent taps. For a menu whose label already fills the row, use just `.stationaryMenu()`.

## Compatibility

Both modifiers are active on iPhone and iPad from iOS 26. Earlier systems and other platforms keep the original view. Requires Swift 6.2 or later.

Apply the modifier directly to a menu that opens on tap or to a menu-style picker. The implementation hosts the original view in a UIKit control and uses the primary menu button supplied by SwiftUI. Controls with a separate primary action and long-press menus are outside its scope. SwiftUI's underlying button hierarchy can change across OS versions.

The hosting boundary forwards common presentation values. If a label needs custom environment data, read it in the enclosing view and pass it to the label explicitly.
