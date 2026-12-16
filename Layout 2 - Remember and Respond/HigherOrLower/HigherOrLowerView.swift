//
//  HigherOrLowerView.swift
//  HigherOrLower
//
//  The screen the app shows when it runs.
//

import SwiftUI

struct HigherOrLowerView: View {
    
    // Mark: - Stored Porpeties
    
    // Three decks. New Game deals one of them, chosen at random.
    let deckOne: [Int] = [7, 3, 10, 1, 8, 12, 5, 9, 2, 11]
    let deckTwo: [Int] = [4, 9, 6, 13, 2, 8, 11, 5, 1, 10]
    let deckThree: [Int] = [10, 6, 2, 12, 7, 3, 9, 13, 4, 8]
    
    // The game the scren shows.
    @State var game: Game = Game(
        cards: [7, 3, 10, 1, 8, 12, 9, 2, 11],
        position: 0,
        score: 0,
        message: "Will the next card be higher or lower?"
    )

    // MARK: - Computed properties
    
    
    // A hint: how many cards in the deck ae higher then the current cards
    var higherHint: String {
        let higher: Int = higherCount(
            cards: game.cards,
            current: game.currentCard
        )
        
        return "Higher cards in this deck: \(higher)"
    }
    
    
    // A hint: how many cards in the deck are lower than the current card.
    var lowerHint: String {
        let lower: Int = lowerCount(cards: game.cards, current: game.currentCard)
        return "Lower cards in this deck: \(lower)"
    }
    
    // This defines the user interface

    var body: some View {
        VStack(spacing: 20) {

            // The title and the score, pushed apart.
            HStack {
                Text("Higher or Lower")
                    .font(.title2)
                Spacer()
                Text("Score: \(game.score)")
                    .font(.title2)
                // Starts again with one of the three decks.
                Button("New Game") {
                    startNewGame()
                }
            }

            Spacer()

            // The card showing now.
            Text("\(game.cards[game.position])")
                .font(.system(size: 80))
                .foregroundStyle(Color.black)
                .frame(width: 120, height: 180)
                .background(Color.white)
                .clipShape(RoundedRectangle(cornerRadius: 16))

            // A message for the player.
            Text(game.message)
            
            // A hint
            Text(higherHint)
            
            // A hint
            Text(lowerHint)
            


            Spacer()

            // The two guesses, side by side.
            HStack {
                Button("Higher") {
                    guessHigher()
                }
                .buttonStyle(.borderedProminent)
                .disabled(!game.hasNextCard)
                 
                Button("Lower") {
                    guessLower()
                }
                .buttonStyle(.borderedProminent)
                .disabled(!game.hasNextCard)
            }

        }
        .padding()
        .frame(width: 420, height: 480)
    }
    
    // MARK: - Functions
     
    // Runs when the player clicks Higher.
    func guessHigher() {
        let nextCard: Int = game.cards[game.position + 1]
        // Add one to the score if the guess was right.
        if nextCard > game.cards[game.position] {
            game.score += 1
            game.message = "Right! The next card is \(nextCard)."
        } else {
            game.message = "Wrong. The next card is \(nextCard)."
        }
        game.position += 1
        if !game.hasNextCard {
            game.message = "Game over. Your score is \(game.score)."
        }
    }
     
    // Runs when the player clicks Lower.
    func guessLower() {
        let nextCard: Int = game.cards[game.position + 1]
        // Add one to the score if the guess was right.
        if nextCard < game.cards[game.position] {
            game.score += 1
        }
        game.position += 1
    }
    // Runs when the player clicks New Game.
    // Chooses one of the three decks at random, and starts a new game with it.
    func startNewGame() {
        let deckNumber: Int = Int.random(in: 1...3)
        var newCards: [Int] = deckOne
        // Use deckTwo when deckNumber is 2, and deckThree when it is 3.
        if deckNumber == 2 {
            newCards = deckTwo
        } else if deckNumber == 3 {
            newCards = deckThree
        }
        game = Game(
            cards: newCards,
            position: 0,
            score: 0,
            message: "Will the next card be higher or lower?"
            
        )
    }
}

#Preview {
    HigherOrLowerView()
    
}
