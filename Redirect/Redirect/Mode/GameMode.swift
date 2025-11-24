//
//  GameMode.swift
//  Redirect
//
//  Created by Zhao on 2025/11/22.
//

import Foundation

enum GameMode {
    case endless
    case timeAttack(duration: Int)
    
    var displayName: String {
        switch self {
        case .endless:
            return "Endless Mode"
        case .timeAttack(let duration):
            return "Time Attack - \(duration)s"
        }
    }
    
    var description: String {
        switch self {
        case .endless:
            return "Play until you quit. No time limit!"
        case .timeAttack(let duration):
            return "Score as much as possible in \(duration) seconds!"
        }
    }
}

