//
//  Models.swift
//  geo-master
//

import SwiftUI

// MARK: - Continent

enum Continent: String, CaseIterable, Codable, Hashable {
    case africa   = "Africa"
    case americas = "Americas"
    case asia     = "Asia"
    case europe   = "Europe"
    case oceania  = "Oceania"

    var emoji: String {
        switch self {
        case .africa:   return "🌍"
        case .americas: return "🌎"
        case .asia:     return "🌏"
        case .europe:   return "🏛️"
        case .oceania:  return "🏝️"
        }
    }

    var color: Color {
        switch self {
        case .africa:   return Color(red: 0.92, green: 0.55, blue: 0.12)
        case .americas: return Color(red: 0.18, green: 0.72, blue: 0.32)
        case .asia:     return Color(red: 0.86, green: 0.15, blue: 0.15)
        case .europe:   return Color(red: 0.20, green: 0.42, blue: 0.88)
        case .oceania:  return Color(red: 0.08, green: 0.68, blue: 0.76)
        }
    }
}

// MARK: - Country

struct Country: Identifiable {
    let id = UUID()
    let name: String
    let capital: String
    let flag: String
    let continent: Continent
}

// MARK: - Quiz

enum QuizMode: String, CaseIterable {
    case flag    = "Guess the Flag"
    case capital = "Guess the Capital"

    var icon: String {
        switch self {
        case .flag:    return "flag.fill"
        case .capital: return "building.columns.fill"
        }
    }

    var description: String {
        switch self {
        case .flag:    return "Match the country to its flag"
        case .capital: return "Name the capital city"
        }
    }
}

struct QuizQuestion: Identifiable {
    let id = UUID()
    let country: Country
    let options: [String]
    let correctAnswer: String
}
