// swift-tools-version: 5.9
//
//  Package.swift
//  AnalyticsDateRangePickerSwiftUI
//
//  Copyright (c) 2026 Muhammad Junaid Babar
//  GitHub: https://github.com/mjunaid0913
//
//  Swift Package Manager manifest for the SwiftUI date range picker.
//

import PackageDescription

let package = Package(
    name: "AnalyticsDateRangePickerSwiftUI",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "AnalyticsDateRangePickerSwiftUI", targets: ["AnalyticsDateRangePickerSwiftUI"])
    ],
    targets: [
        .target(name: "AnalyticsDateRangePickerSwiftUI", path: "Sources/AnalyticsDateRangePickerSwiftUI")
    ]
)
