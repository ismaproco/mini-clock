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
    // Force 24-hour format with leading zeros
        private static let timeFormatter: DateFormatter = {
            let f = DateFormatter()
            f.dateFormat = "HH:mm"     // explicit 24-hour format
            f.locale = Locale(identifier: "en_US_POSIX") // stable behavior
            return f
        }()

        private var backgroundColor: Color {
            Color(NSColor.clear)
        }

        var body: some View {
            TimelineView(.periodic(from: .now, by: 1)) { ctx in
                        GeometryReader { geo in
                            Text(Self.timeFormatter.string(from: ctx.date))
                                .font(.system(
                                    size: min(geo.size.width, geo.size.height) ,
                                    weight: .bold,
                                    design: .rounded))
                                .monospacedDigit() // keeps digits aligned
                                .foregroundColor(.white) // choose color that contrasts with backgrounds
                                .shadow(color: Color.black.opacity(0.75), radius: 6, x: 0, y: 2)
                                .frame(maxWidth: .infinity, maxHeight: .infinity)
                                .contentShape(Rectangle())
                        }
                    }
            .background(Color.clear)
                    .frame(minWidth: 160, minHeight: 10)
        }
}

#Preview {
    ContentView().frame(width: 100, height: 30)
}

