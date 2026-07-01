//
//  AnalyticsDateRangePickerConfiguration.swift
//  AnalyticsDateRangePickerSwiftUI
//
//  Copyright (c) 2026 Muhammad Junaid Babar
//  GitHub: https://github.com/mjunaid0913
//
//  Runtime styling and behavior options for the SwiftUI picker.
//

import Foundation
import SwiftUI

// MARK: - Configuration

/// Configuration object used to customize colors, sizing, and calendar behavior.
public struct AnalyticsDateRangePickerConfiguration {
    /// Primary color for selected dates, selected presets, and the Apply button.
    public var tintColor: Color

    /// Text color displayed on selected date and preset backgrounds.
    public var selectedTextColor: Color

    /// Background color for the picker surface.
    public var backgroundColor: Color

    /// Background color for unselected preset chips.
    public var chipBackgroundColor: Color

    /// Calendar used for date calculations and weekday ordering.
    public var calendar: Calendar

    /// Optional lower bound for selectable dates.
    public var minimumDate: Date?

    /// Optional upper bound for selectable dates.
    public var maximumDate: Date?

    public init(
        tintColor: Color = .blue,
        selectedTextColor: Color = .white,
        backgroundColor: Color = Color(.systemBackground),
        chipBackgroundColor: Color = Color(.secondarySystemBackground),
        calendar: Calendar = .current,
        minimumDate: Date? = nil,
        maximumDate: Date? = nil
    ) {
        self.tintColor = tintColor
        self.selectedTextColor = selectedTextColor
        self.backgroundColor = backgroundColor
        self.chipBackgroundColor = chipBackgroundColor
        self.calendar = calendar
        self.minimumDate = minimumDate
        self.maximumDate = maximumDate
    }
}
