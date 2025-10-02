//
//  ContentView.swift
//  mini-clock
//
//  Created by Ismael Jimenez on 10/2/25.
//

import SwiftUI
import AppKit

struct ContentView: View {
    // Formatters for hour and minute separately (locale-aware)
        private static let hourFormatter: DateFormatter = {
            let f = DateFormatter()
            // "j" picks 12/24-hour style according to user locale; "j" + "H" isn't used directly,
            // so use template "j" to get hour only.
            f.setLocalizedDateFormatFromTemplate("j")
            return f
        }()

        private static let minuteFormatter: DateFormatter = {
            let f = DateFormatter()
            f.setLocalizedDateFormatFromTemplate("mm")
            return f
        }()

        private var backgroundColor: Color {
            Color(NSColor.windowBackgroundColor)
        }

        var body: some View {
            // Update every second. Change 'by: 60' if you want once-per-minute updates.
            TimelineView(.periodic(from: .now, by: 1)) { context in
                GeometryReader { geo in
                    HStack(spacing: 2) {
                        Spacer()
                        Text(Self.hourFormatter.string(from: context.date))
                            .font(.system(size: min(geo.size.width, geo.size.height) * 0.04,
                                          weight: .bold, design: .rounded))
                            .monospacedDigit()
                            .foregroundColor(.primary)
                        Text(":")
                        Text(Self.minuteFormatter.string(from: context.date))
                            .font(.system(size: min(geo.size.width, geo.size.height) * 0.04,
                                          weight: .semibold, design: .rounded))
                            .monospacedDigit()
                            .foregroundColor(.primary)
                        Spacer()
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                    .background(backgroundColor)
                }
            }
        }
}

#Preview {
    ContentView()
}
