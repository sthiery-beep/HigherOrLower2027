//
//  Card.swift
//  HigherOrLower
//
//  Created by Sacha Thiery on 15/12/2026.
//

import Foundation

struct Game {
    
    // Mark: - Stored properties
    
    // The Value of the cards - in the order they are dealt
    let cards: [Int]
    
    //index of the card that is showing fight now
    var position: Int
    
    // Hoew many guesses were correct
    var score: Int
    
    // What the game is saying to the player
    var message: String
    
}
