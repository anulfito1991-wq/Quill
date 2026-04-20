import Foundation
import SwiftData

@Model
final class PlayerStats {
    var totalPuzzlesCompleted: Int
    var currentStreak: Int
    var longestStreak: Int
    var lastCompletionDay: Date?
    var hintsUsedToday: Int
    var hintsDayAnchor: Date?
    var lastDailyCompletedKey: Int

    init() {
        self.totalPuzzlesCompleted = 0
        self.currentStreak = 0
        self.longestStreak = 0
        self.lastCompletionDay = nil
        self.hintsUsedToday = 0
        self.hintsDayAnchor = nil
        self.lastDailyCompletedKey = 0
    }

    static let freeHintsPerDay = 3

    var hintsRemainingToday: Int {
        let today = Calendar.current.startOfDay(for: .now)
        if let anchor = hintsDayAnchor, Calendar.current.isDate(anchor, inSameDayAs: today) {
            return max(0, Self.freeHintsPerDay - hintsUsedToday)
        }
        return Self.freeHintsPerDay
    }

    func consumeHint() -> Bool {
        refreshHintAnchor()
        guard hintsUsedToday < Self.freeHintsPerDay else { return false }
        hintsUsedToday += 1
        return true
    }

    private func refreshHintAnchor() {
        let today = Calendar.current.startOfDay(for: .now)
        if hintsDayAnchor == nil || !Calendar.current.isDate(hintsDayAnchor!, inSameDayAs: today) {
            hintsDayAnchor = today
            hintsUsedToday = 0
        }
    }

    func recordCompletion(isDaily: Bool, dailyKey: Int = 0) {
        totalPuzzlesCompleted += 1
        let today = Calendar.current.startOfDay(for: .now)
        if let last = lastCompletionDay {
            if Calendar.current.isDate(last, inSameDayAs: today) {
                // same day — streak unchanged
            } else if let yesterday = Calendar.current.date(byAdding: .day, value: -1, to: today),
                      Calendar.current.isDate(last, inSameDayAs: yesterday) {
                currentStreak += 1
            } else {
                currentStreak = 1
            }
        } else {
            currentStreak = 1
        }
        longestStreak = max(longestStreak, currentStreak)
        lastCompletionDay = today
        if isDaily {
            lastDailyCompletedKey = dailyKey
        }
    }
}
