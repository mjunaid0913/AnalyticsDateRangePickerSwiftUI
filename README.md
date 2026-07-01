# AnalyticsDateRangePickerSwiftUI

Copyright (c) 2026 Muhammad Junaid Babar  
GitHub: [https://github.com/mjunaid0913](https://github.com/mjunaid0913)

`AnalyticsDateRangePickerSwiftUI` is a SwiftUI Swift Package for selecting analytics-style date ranges on iPhone and iPad.

The picker is designed for dashboards, reporting screens, and filters where users commonly need presets like Today, Last 7 Days, Last 30 Days, This Month, Last Month, and Custom Range.

## Features

- SwiftUI-native implementation
- Swift Package Manager support
- iPhone sheet layout with preset chips and a single-month calendar
- iPad popover layout with preset sidebar and two-month calendar
- Adaptive or manually forced layouts with `.automatic`, `.compact`, and `.regular`
- Built-in Cancel and Apply actions
- Final result includes `startDate`, `endDate`, and selected preset
- Configurable tint color, selected text color, background color, chip color, calendar, and date limits

## Requirements

- iOS 14.0+
- Swift 5.9+
- Xcode 15+

## Screenshots

| iPhone | iPad |
| --- | --- |
| ![iPhone](Screenshots/iphone.png) | ![iPad](Screenshots/ipad.png) |

## Installation

### Xcode

1. Open your app in Xcode.
2. Select `File > Add Package Dependencies...`.
3. Enter the GitHub repository URL:

```text
https://github.com/mjunaid0913/AnalyticsDateRangePickerSwiftUI.git
```

4. Choose the version rule you want.
5. Add `AnalyticsDateRangePickerSwiftUI` to your app target.

### Package.swift

```swift
dependencies: [
    .package(url: "https://github.com/mjunaid0913/AnalyticsDateRangePickerSwiftUI.git", from: "1.0.0")
]
```

Then add the product to your target:

```swift
.target(
    name: "YourApp",
    dependencies: [
        .product(name: "AnalyticsDateRangePickerSwiftUI", package: "AnalyticsDateRangePickerSwiftUI")
    ]
)
```

## SwiftUI Usage

```swift
import SwiftUI
import AnalyticsDateRangePickerSwiftUI

struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    @State private var isPickerPresented = false
    @State private var result: ADRPDateRangeResult?

    var body: some View {
        Button("Select Date Range") {
            isPickerPresented = true
        }
        .popover(
            isPresented: Binding(
                get: { isPickerPresented && horizontalSizeClass != .compact },
                set: { if !$0 { isPickerPresented = false } }
            ),
            attachmentAnchor: .rect(.bounds),
            arrowEdge: .top
        ) {
            picker(layout: .regular)
                .frame(width: 820, height: 400)
                .padding(.horizontal, 16)
        }
        .sheet(
            isPresented: Binding(
                get: { isPickerPresented && horizontalSizeClass == .compact },
                set: { if !$0 { isPickerPresented = false } }
            )
        ) {
            picker(layout: .compact)
                .presentationDetents([.large])
        }
    }

    private func picker(layout: AnalyticsDateRangePickerLayout) -> some View {
        AnalyticsDateRangePicker(layout: layout) { selectedRange in
            result = selectedRange
            isPickerPresented = false
        } onCancel: {
            isPickerPresented = false
        }
    }
}
```

## Configuration

```swift
let config = AnalyticsDateRangePickerConfiguration(
    tintColor: .blue,
    selectedTextColor: .white,
    backgroundColor: Color(.systemBackground),
    chipBackgroundColor: Color(.secondarySystemBackground),
    calendar: .current,
    minimumDate: nil,
    maximumDate: nil
)
```

Available configuration values:

| Property | Description |
| --- | --- |
| `tintColor` | Selected preset/date color and Apply button color |
| `selectedTextColor` | Text color used on selected backgrounds |
| `backgroundColor` | Picker surface background |
| `chipBackgroundColor` | Unselected iPhone preset chip background |
| `calendar` | Calendar used for weekday order and date math |
| `minimumDate` | Optional lower bound for selectable dates |
| `maximumDate` | Optional upper bound for selectable dates |

## Layout

```swift
AnalyticsDateRangePicker(layout: .automatic) { result in }
AnalyticsDateRangePicker(layout: .compact) { result in }
AnalyticsDateRangePicker(layout: .regular) { result in }
```

Available layouts:

| Layout | Description |
| --- | --- |
| `.automatic` | Uses SwiftUI horizontal size class |
| `.compact` | Forces iPhone-style preset chips and one-month calendar |
| `.regular` | Forces iPad-style sidebar and two-month calendar |

## Result

The Apply action returns an `ADRPDateRangeResult`:

```swift
public struct ADRPDateRangeResult: Equatable {
    public let startDate: Date
    public let endDate: Date
    public let preset: ADRPDateRangePreset
}
```

Available presets:

```swift
today
yesterday
last7Days
last30Days
thisMonth
lastMonth
custom
```

## Example App

Open the included example project:

```text
Example/AnalyticsDateRangePickerSwiftUIExample/AnalyticsDateRangePickerSwiftUIExample.xcodeproj
```

Run it on an iPhone or iPad simulator to verify both SwiftUI layouts.


## License

AnalyticsDateRangePickerSwiftUI is available under the MIT license. See `LICENSE` for details.

# Author

Muhammad Junaid Babar

iOS Developer passionate about building scalable and clean Swift applications.
