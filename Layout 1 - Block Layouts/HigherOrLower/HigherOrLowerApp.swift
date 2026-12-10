//
//  HigherOrLowerApp.swift
//  HigherOrLower
//
//  Starts the app and shows the game screen.
//  You do not need to change anything here.
//

import SwiftUI

@main
struct HigherOrLowerApp: App {

    // MARK: - Computed properties

    var body: some Scene {
        WindowGroup {
            BlocksView()
        }
        // Open the window at the size the screen asks for.
        .windowResizability(.contentSize)
    }
}
