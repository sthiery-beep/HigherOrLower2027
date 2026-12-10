//
//  GuessButtonsView.swift
//  HigherOrLower
//
//  Challenge 3: build the screen in the picture.
//

import SwiftUI

struct GuessButtonsView: View {

    // MARK: - Computed properties

    var body: some View {
        VStack {
     
            Text("Will the next card be higher or lower?")
     
            // The two buttons, side by side.
            HStack {
                Button("Higher") {
                    // Nothing happens yet.
                }
                .buttonStyle(.borderedProminent)
     
                Button("Lower") {
                    // Nothing happens yet.
                }
                .buttonStyle(.borderedProminent)
            }
     
        }
        .frame(width: 400, height: 300)
    }
}

#Preview {
    GuessButtonsView()
}
