//
//  AnalyticsDateRangePicker.swift
//  AnalyticsDateRangePickerSwiftUI
//
//  Copyright (c) 2026 Muhammad Junaid Babar
//  GitHub: https://github.com/mjunaid0913
//
//  SwiftUI date range picker with iPhone and iPad friendly layouts.
//

import SwiftUI

// MARK: - Layout

/// Controls which visual layout the picker should use.
public enum AnalyticsDateRangePickerLayout {
    /// Uses SwiftUI horizontal size class to choose iPhone or iPad layout.
    case automatic

    /// Uses the compact iPhone-style layout.
    case compact

    /// Uses the regular iPad-style layout with sidebar and two visible months.
    case regular
}

// MARK: - Picker

/// SwiftUI date range picker.
///
/// Present this view in a `.sheet`, `.popover`, or any custom container. It returns
/// an `ADRPDateRangeResult` through `onApply` and calls `onCancel` when cancelled.
public struct AnalyticsDateRangePicker: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    private let config: AnalyticsDateRangePickerConfiguration
    private let layout: AnalyticsDateRangePickerLayout
    private let onApply: (ADRPDateRangeResult) -> Void
    private let onCancel: () -> Void

    @State private var selectedPreset: ADRPDateRangePreset
    @State private var startDate: Date
    @State private var endDate: Date
    @State private var leftMonth: Date

    private var isCompact: Bool {
        switch layout {
        case .automatic:
            return horizontalSizeClass == .compact
        case .compact:
            return true
        case .regular:
            return false
        }
    }

    public init(
        configuration: AnalyticsDateRangePickerConfiguration = AnalyticsDateRangePickerConfiguration(),
        layout: AnalyticsDateRangePickerLayout = .automatic,
        startDate: Date? = nil,
        endDate: Date? = nil,
        initialPreset: ADRPDateRangePreset = .last30Days,
        onApply: @escaping (ADRPDateRangeResult) -> Void,
        onCancel: @escaping () -> Void = {}
    ) {
        let calendar = configuration.calendar
        let today = calendar.startOfDay(for: Date())
        let defaultStart = startDate ?? calendar.date(byAdding: .day, value: -29, to: today)!
        let defaultEnd = endDate ?? today

        self.config = configuration
        self.layout = layout
        self.onApply = onApply
        self.onCancel = onCancel
        _selectedPreset = State(initialValue: initialPreset)
        _startDate = State(initialValue: calendar.startOfDay(for: defaultStart))
        _endDate = State(initialValue: calendar.startOfDay(for: defaultEnd))
        _leftMonth = State(initialValue: calendar.monthStart(for: defaultStart))
    }

    public var body: some View {
        VStack(spacing: 0) {
            if isCompact {
                compactContent
            } else {
                regularContent
            }

            Divider()
            footer
        }
        .background(config.backgroundColor)
        .onAppear {
            selectPreset(selectedPreset)
        }
    }

    // MARK: Layouts

    private var compactContent: some View {
        VStack(spacing: 18) {
            presetChipGrid
            selectedRangeText
            Divider()
            monthHeader(singleMonth: true)
            calendarGrid(for: leftMonth)
                .frame(height: 336)
        }
        .padding(16)
    }

    private var regularContent: some View {
        HStack(spacing: 0) {
            presetSidebar
                .frame(width: 150)
                .overlay(Divider(), alignment: .trailing)

            VStack(spacing: 0) {
                monthHeader(singleMonth: false)
                    .frame(height: 48)

                HStack(spacing: 16) {
                    calendarGrid(for: leftMonth)
                    calendarGrid(for: config.calendar.date(byAdding: .month, value: 1, to: leftMonth)!)
                }
                .padding(.horizontal, 12)
            }
        }
        .frame(minWidth: 760, minHeight: 328)
        .padding(.horizontal, 16)
        .padding(.top, 16)
    }

    // MARK: Presets

    private var presetSidebar: some View {
        VStack(spacing: 0) {
            ForEach(ADRPDateRangePreset.allCases) { preset in
                Button {
                    selectPreset(preset)
                } label: {
                    Text(preset.title)
                        .font(.system(size: 15))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 16)
                        .frame(height: 40)
                        .foregroundColor(preset == selectedPreset ? config.selectedTextColor : .primary)
                        .background(preset == selectedPreset ? config.tintColor : Color.clear)
                }
                .buttonStyle(.plain)
            }
            Spacer()
        }
    }

    private var presetChipGrid: some View {
        let columns = [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
        return LazyVGrid(columns: columns, spacing: 10) {
            ForEach(ADRPDateRangePreset.allCases) { preset in
                Button {
                    selectPreset(preset)
                } label: {
                    Text(preset.title)
                        .font(.system(size: 14, weight: .semibold))
                        .lineLimit(1)
                        .minimumScaleFactor(0.75)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 6)
                        .foregroundColor(preset == selectedPreset ? config.selectedTextColor : .primary)
                        .background(preset == selectedPreset ? config.tintColor : config.chipBackgroundColor)
                        .cornerRadius(8)
                }
                .buttonStyle(.plain)
            }
        }
    }

    // MARK: Calendar

    private func monthHeader(singleMonth: Bool) -> some View {
        HStack {
            Button {
                leftMonth = config.calendar.date(byAdding: .month, value: -1, to: leftMonth)!
            } label: {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .semibold))
                    .frame(width: 44, height: 44)
            }

            Spacer()

            Text(monthTitle(for: leftMonth))
                .font(.system(size: isCompact ? 17 : 15, weight: .bold))

            if !singleMonth {
                Spacer()
                Text(monthTitle(for: config.calendar.date(byAdding: .month, value: 1, to: leftMonth)!))
                    .font(.system(size: 15, weight: .bold))
            }

            Spacer()

            Button {
                leftMonth = config.calendar.date(byAdding: .month, value: 1, to: leftMonth)!
            } label: {
                Image(systemName: "chevron.right")
                    .font(.system(size: 18, weight: .semibold))
                    .frame(width: 44, height: 44)
            }
        }
        .foregroundColor(config.tintColor)
        .padding(.horizontal, isCompact ? 0 : 8)
    }

    private func calendarGrid(for month: Date) -> some View {
        VStack(spacing: isCompact ? 6 : 2) {
            weekdayHeader

            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: isCompact ? 2 : 1), count: 7), spacing: isCompact ? 6 : 2) {
                ForEach(0..<42, id: \.self) { index in
                    if let date = dateForIndex(index, month: month) {
                        dayButton(date: date, month: month)
                    }
                }
            }
        }
    }

    private var weekdayHeader: some View {
        HStack(spacing: 0) {
            ForEach(config.calendar.shortWeekdaySymbols, id: \.self) { symbol in
                Text(String(symbol.prefix(2)))
                    .font(.system(size: isCompact ? 12 : 11, weight: .bold))
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity)
            }
        }
        .frame(height: isCompact ? 34 : 24)
    }

    private func dayButton(date: Date, month: Date) -> some View {
        let inMonth = isInShownMonth(date, month: month)
        let selected = isSelected(date)

        return Button {
            selectDate(date)
        } label: {
            Text("\(config.calendar.component(.day, from: date))")
                .font(.system(size: isCompact ? 16 : 13))
                .frame(maxWidth: .infinity)
                .frame(height: isCompact ? 42 : 32)
                .foregroundColor(selected ? config.selectedTextColor : (inMonth ? .primary : .secondary.opacity(0.6)))
                .background(selected ? config.tintColor : Color.clear)
                .cornerRadius(6)
        }
        .buttonStyle(.plain)
        .disabled(!canSelect(date))
        .opacity(canSelect(date) ? 1 : 0.35)
    }

    // MARK: Footer

    private var footer: some View {
        HStack(spacing: 12) {
            if !isCompact {
                HStack(spacing: 0) {
                    selectedRangeText
                        .frame(width: 150, alignment: .leading)
                        .padding(.leading, 16)
                        .overlay(Divider(), alignment: .trailing)

                    Spacer()
                }
                .frame(maxWidth: .infinity, alignment: .leading)
            } else {
                Spacer()
            }

            Button("Cancel", action: onCancel)
                .foregroundColor(config.tintColor)
                .frame(width: 76, height: 36)

            Button {
                onApply(ADRPDateRangeResult(startDate: startDate, endDate: endDate, preset: selectedPreset))
            } label: {
                Text("Apply")
                    .foregroundColor(config.selectedTextColor)
                    .frame(width: 72, height: 36)
                    .background(config.tintColor)
                    .cornerRadius(6)
            }
            .buttonStyle(.plain)
        }
        .padding(.leading, isCompact ? 10 : 16)
        .padding(.trailing, isCompact ? 10 : 48)
        .frame(height: 56)
    }

    private var selectedRangeText: some View {
        Text("\(formatted(startDate)) - \(formatted(endDate))")
            .font(.system(size: isCompact ? 15 : 13, weight: .medium))
            .foregroundColor(.secondary)
            .lineLimit(1)
            .minimumScaleFactor(0.75)
    }

    // MARK: Selection

    private func selectPreset(_ preset: ADRPDateRangePreset) {
        selectedPreset = preset
        let calendar = config.calendar
        let today = calendar.startOfDay(for: Date())

        switch preset {
        case .today:
            startDate = today
            endDate = today
        case .yesterday:
            startDate = calendar.date(byAdding: .day, value: -1, to: today)!
            endDate = startDate
        case .last7Days:
            startDate = calendar.date(byAdding: .day, value: -6, to: today)!
            endDate = today
        case .last30Days:
            startDate = calendar.date(byAdding: .day, value: -29, to: today)!
            endDate = today
        case .thisMonth:
            startDate = calendar.monthStart(for: today)
            endDate = today
        case .lastMonth:
            let thisMonth = calendar.monthStart(for: today)
            startDate = calendar.date(byAdding: .month, value: -1, to: thisMonth)!
            endDate = calendar.date(byAdding: .day, value: -1, to: thisMonth)!
        case .custom:
            break
        }

        leftMonth = calendar.monthStart(for: startDate)
    }

    private func selectDate(_ date: Date) {
        selectedPreset = .custom
        let normalizedDate = config.calendar.startOfDay(for: date)

        if config.calendar.compare(normalizedDate, to: startDate, toGranularity: .day) == .orderedAscending ||
            !config.calendar.isDate(startDate, inSameDayAs: endDate) {
            startDate = normalizedDate
            endDate = normalizedDate
        } else {
            endDate = normalizedDate
        }

        if config.calendar.compare(startDate, to: endDate, toGranularity: .day) == .orderedDescending {
            swap(&startDate, &endDate)
        }
    }

    // MARK: Date Helpers

    private func dateForIndex(_ index: Int, month: Date) -> Date? {
        let first = config.calendar.monthStart(for: month)
        let offset = config.calendar.component(.weekday, from: first) - config.calendar.firstWeekday
        let normalizedOffset = offset < 0 ? offset + 7 : offset
        return config.calendar.date(byAdding: .day, value: index - normalizedOffset, to: first)
    }

    private func isInShownMonth(_ date: Date, month: Date) -> Bool {
        config.calendar.component(.month, from: date) == config.calendar.component(.month, from: month) &&
            config.calendar.component(.year, from: date) == config.calendar.component(.year, from: month)
    }

    private func isSelected(_ date: Date) -> Bool {
        config.calendar.compare(date, to: startDate, toGranularity: .day) != .orderedAscending &&
            config.calendar.compare(date, to: endDate, toGranularity: .day) != .orderedDescending
    }

    private func canSelect(_ date: Date) -> Bool {
        if let minimumDate = config.minimumDate,
           config.calendar.compare(date, to: minimumDate, toGranularity: .day) == .orderedAscending {
            return false
        }

        if let maximumDate = config.maximumDate,
           config.calendar.compare(date, to: maximumDate, toGranularity: .day) == .orderedDescending {
            return false
        }

        return true
    }

    private func formatted(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: date)
    }

    private func monthTitle(for date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM yyyy"
        return formatter.string(from: date)
    }
}

// MARK: - Calendar Helpers

private extension Calendar {
    func monthStart(for date: Date) -> Date {
        self.date(from: dateComponents([.year, .month], from: date)) ?? startOfDay(for: date)
    }
}
