//
//  Rules.swift
//  HigherOrLower
//
//  Created by Sacha Thiery on 16/12/2026.
//

import Foundation

// Counts how many cards in the deck are higher than the current card.
func higherCount(cards: [Int], current: Int) -> Int {
    var count: Int = 0
    for card in cards {
        if card > current {
            count += 1
        }
    }
    return count
}

// Counts how many cards in the deck are lower than the current card.
func lowerCount(cards: [Int], current: Int) -> Int {
    var count: Int = 0
    for card in cards {
        if card < current {
            count += 1
        }
    }
    return count
}

