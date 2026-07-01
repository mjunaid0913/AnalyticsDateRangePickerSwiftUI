//
//  ContentView.swift
//  AnalyticsDateRangePickerSwiftUIExample
//
//  Copyright (c) 2026 Muhammad Junaid Babar
//  GitHub: https://github.com/mjunaid0913
//
//  Example screen for presenting AnalyticsDateRangePickerSwiftUI.
//

import SwiftUI
import AnalyticsDateRangePickerSwiftUI

struct ContentView: View {
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass

    @State private var isPickerPresented = false
    @State private var result: ADRPDateRangeResult?

    private let formatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter
    }()

    var body: some View {
        VStack(spacing: 24) {
            Button("Select Date Range") {
                isPickerPresented = true
            }
            .font(.headline)
            .foregroundColor(.white)
            .frame(maxWidth: .infinity)
            .frame(height: 52)
            .background(Color.blue)
            .cornerRadius(10)
            .popover(
                isPresented: popoverBinding,
                attachmentAnchor: .rect(.bounds),
                arrowEdge: .top
            ) {
                pickerContent
                    .frame(width: 820, height: 400)
                    .padding(.horizontal, 16)
            }

            Text(resultText)
                .multilineTextAlignment(.center)
        }
        .padding(24)
        .sheet(isPresented: sheetBinding) {
            pickerContent
            .presentationDetents([.large])
        }
    }

    private var shouldUsePopover: Bool {
        horizontalSizeClass != .compact
    }

    private var sheetBinding: Binding<Bool> {
        Binding {
            isPickerPresented && !shouldUsePopover
        } set: { newValue in
            if !newValue {
                isPickerPresented = false
            }
        }
    }

    private var popoverBinding: Binding<Bool> {
        Binding {
            isPickerPresented && shouldUsePopover
        } set: { newValue in
            if !newValue {
                isPickerPresented = false
            }
        }
    }

    private var pickerContent: some View {
        AnalyticsDateRangePicker(layout: shouldUsePopover ? .regular : .compact) { selectedRange in
            result = selectedRange
            isPickerPresented = false
        } onCancel: {
            isPickerPresented = false
        }
    }

    private var resultText: String {
        guard let result else {
            return "No range selected"
        }

        return """
        Preset: \(result.preset.title)
        Start: \(formatter.string(from: result.startDate))
        End: \(formatter.string(from: result.endDate))
        """
    }
}

#Preview {
    ContentView()
}
