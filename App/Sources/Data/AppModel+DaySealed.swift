import Foundation

/// The signature moment (docs/DESIGN_LANGUAGE.md): when both of you finish every habit of the day, both
/// characters cheer, full screen. Once per day on each phone; never stacked on another celebration.
extension AppModel {
    func evaluateDaySealed() {
        guard route == .main, me != nil, presentedDaySealed == nil,
              let mine = myToday, let theirs = partnerToday,
              let day = mine.dayNumber, theirs.dayNumber != nil,
              !mine.isPaused, !state.isFrozen,
              mine.isComplete, theirs.isComplete else { return }
        let key = "day-sealed-\(mine.localDate.string)"
        guard !SeenEvents.contains(key) else { return }
        SeenEvents.insert([key])
        // Another celebration is already on screen (a streak milestone, a rank-up, the end of a challenge):
        // that one is today's moment, so don't stack a second.
        guard presentedRankUp == nil, presentedPactMilestone == nil, presentedDay75 == nil, presentedRoundEnd == nil,
              presentedSave == nil, presentedMilestone == nil, !presentedPartnerJoined else { return }
        presentedDaySealed = day
        Haptics.success()
    }
}
