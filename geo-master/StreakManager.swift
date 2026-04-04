//
//  StreakManager.swift
//  geo-master
//

import Foundation
import Combine

class StreakManager: ObservableObject {
    @Published var streaks: [Continent: Int] = [:]

    private let defaults = UserDefaults.standard

    init() {
        for continent in Continent.allCases {
            streaks[continent] = savedStreak(for: continent)
        }
    }

    func savedStreak(for continent: Continent) -> Int {
        defaults.integer(forKey: countKey(continent))
    }

    /// Call when the user finishes a quiz session for a continent.
    func recordCompletion(for continent: Continent) {
        let calendar = Calendar.current
        let today = calendar.startOfDay(for: Date())

        if let lastDate = defaults.object(forKey: dateKey(continent)) as? Date {
            let lastDay = calendar.startOfDay(for: lastDate)
            let days = calendar.dateComponents([.day], from: lastDay, to: today).day ?? 0

            if days == 0 {
                return // Already played today — don't change streak
            } else if days == 1 {
                defaults.set(savedStreak(for: continent) + 1, forKey: countKey(continent))
            } else {
                defaults.set(1, forKey: countKey(continent))
            }
        } else {
            defaults.set(1, forKey: countKey(continent))
        }

        defaults.set(Date(), forKey: dateKey(continent))
        streaks[continent] = savedStreak(for: continent)
    }

    private func countKey(_ continent: Continent) -> String { "streak_count_\(continent.rawValue)" }
    private func dateKey(_ continent: Continent) -> String  { "streak_date_\(continent.rawValue)"  }
}
