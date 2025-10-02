//
//  mini_clockApp.swift
//  mini-clock
//
//  Created by Ismael Jimenez on 10/2/25.
//

import SwiftUI

@main
struct mini_clockApp: App {
    // Keep a strong reference so the window isn't freed
        private var window: NSWindow!

        init() {
            let contentView = ContentView()

                    // Use .borderless for a fully borderless window.
                    // If you want traffic lights (close/minimize/zoom) but no title bar,
                    // use [.titled, .fullSizeContentView] and set titleVisibility/titlebarAppearsTransparent.
                    let style: NSWindow.StyleMask = [.borderless]

                    window = NSWindow(
                        contentRect: NSRect(x: 0, y: 0, width: 480, height: 300),
                        styleMask: style,
                        backing: .buffered,
                        defer: false
                    )

                    // Appearance & behavior
                    window.isOpaque = true
                    window.backgroundColor = NSColor.clear // keep clear and draw background in SwiftUI if you want rounded corners
                    window.hasShadow = false

                    // Make the window draggable by clicking/dragging its background
                    window.isMovableByWindowBackground = true

                    // Always-on-top: floating keeps it above normal app windows.
                    window.level = .floating

                    // Optionally join all Spaces (appear on every desktop) and appear on full-screen spaces:
                    window.collectionBehavior.insert(.canJoinAllSpaces)
                    window.collectionBehavior.insert(.fullScreenAuxiliary)

                    // If you want the window to ignore Exposé/Command-Tab ordering use:
                    // window.collectionBehavior.insert(.transient)

                    // Embed the SwiftUI view
                    window.contentView = NSHostingView(rootView: contentView)
                    window.center()
                    window.makeKeyAndOrderFront(nil)

                    // Optionally bring the app to front at launch:
                    // NSApp.activate(ignoringOtherApps: true)
        }

        var body: some Scene {
            // Keep WindowGroup empty because we manage the NSWindow ourselves.
            Settings { EmptyView() }
        }
}
