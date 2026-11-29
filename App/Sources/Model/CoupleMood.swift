import Foundation

/// The character genre (docs/DESIGN_LANGUAGE.md): the two characters react to the day, and the app talks like a
/// person. This is the pure part: how each of you is doing today, and the one human line about it.
enum MemberMood: Equatable {
    /// Morning, nothing done yet.
    case fresh(left: Int)
    /// Some habits left (not late yet).
    case going(left: Int)
    /// Evening and habits still left.
    case behind(left: Int)
    /// Everything done today.
    case done

    var isDone: Bool { self == .done }

    var left: Int {
        switch self {
        case .fresh(let n), .going(let n), .behind(let n): return n
        case .done: return 0
        }
    }
}

enum CoupleMood {
    /// From this hour, unfinished habits count as "behind" (matches the 21:00 evening warning).
    static let eveningHour = 21
    /// Before this hour, nothing done yet reads as a fresh morning.
    static let morningEndsHour = 12

    /// How a member is doing today. nil when the day doesn't count (paused, warm-up, before Day 1, no habits).
    static func mood(_ today: MemberToday?, hour: Int) -> MemberMood? {
        guard let t = today, t.dayNumber != nil, !t.isPaused, !t.isFrozen, !t.items.isEmpty else { return nil }
        let left = t.remaining
        if left == 0 { return .done }
        if hour >= eveningHour { return .behind(left: left) }
        if left == t.items.count && hour < morningEndsHour { return .fresh(left: left) }
        return .going(left: left)
    }

    /// One short, human line for the Today card, from my point of view. nil when there's nothing to say.
    static func line(me: MemberMood?, partner: MemberMood?, partnerName: String) -> String? {
        guard let me else { return nil }
        let p = partnerName.isEmpty ? "Your partner" : partnerName
        func habits(_ n: Int) -> String { n == 1 ? "1 habit" : "\(n) habits" }

        switch (me, partner) {
        case (.done, .some(.done)):
            return "You both did it. Day sealed 🎉"
        case (.done, .some(let pm)):
            return "You're done. \(p) has \(habits(pm.left)) left 👀"
        case (.done, .none):
            return "You're done for today 🎉"
        case (.behind(let n), .some(.done)):
            return "\(p)'s done and waiting. \(habits(n)) left, you've got this."
        case (.behind(let n), _):
            return "\(habits(n)) left and the day's almost over. Finish strong."
        case (.going(let n), .some(.done)):
            return "\(p)'s done. You've got \(habits(n)) left 👀"
        case (.fresh(_), .some(.done)):
            return "\(p)'s already done. Your turn ☀️"
        case (.fresh(_), _):
            return "A fresh day for you two. Let's go ☀️"
        case (.going(let n), .some(let pm)):
            return pm.left > 0 ? "\(habits(n)) for you, \(pm.left) for \(p). Go team." : "\(habits(n)) left. Keep going."
        case (.going(let n), .none):
            return "\(habits(n)) left. Keep going."
        }
    }

}
