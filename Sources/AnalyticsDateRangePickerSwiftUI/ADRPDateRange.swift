//
//  ADRPDateRange.swift
//  AnalyticsDateRangePickerSwiftUI
//
//  Copyright (c) 2026 Muhammad Junaid Babar
//  GitHub: https://github.com/mjunaid0913
//
//  Shared date range models returned by the SwiftUI picker.
//

import Foundation

// MARK: - Presets

/// Built-in date range shortcuts displayed by the picker.
public enum ADRPDateRangePreset: Int, CaseIterable, Identifiable, Equatable {
    case today
    case yesterday
    case last7Days
    case last30Days
    case thisMonth
    case lastMonth
    case custom

    public var id: Int { rawValue }

    /// Human-readable label used in preset controls.
    public var title: String {
        switch self {
        case .today: return "Today"
        case .yesterday: return "Yesterday"
        case .last7Days: return "Last 7 Days"
        case .last30Days: return "Last 30 Days"
        case .thisMonth: return "This Month"
        case .lastMonth: return "Last Month"
        case .custom: return "Custom Range"
        }
    }
}

// MARK: - Result

/// Final selection returned when the user taps Apply.
public struct ADRPDateRangeResult: Equatable {
    /// Inclusive start date at the beginning of the selected day.
    public let startDate: Date

    /// Inclusive end date at the beginning of the selected day.
    public let endDate: Date

    /// Preset that produced the result, or `.custom` for manual calendar selection.
    public let preset: ADRPDateRangePreset

    public init(startDate: Date, endDate: Date, preset: ADRPDateRangePreset) {
        self.startDate = startDate
        self.endDate = endDate
        self.preset = preset
    }
}
