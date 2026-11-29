# Pact design language

Read this before designing or changing any screen, widget, notification or App Store asset.
Colour rules live in `docs/BRAND.md`; this file is the point of view on top of them.

## Genre: character

Pact is a daily-habit app for two. Apps people must open every day win with a **character that needs them**
(Finch's bird, Duolingo's owl), not with dashboards. Pact's characters are **the two of you**: your avatars.

**The test:** if you removed the characters, the app should feel broken, not just plainer.
A character sitting in a corner is decoration. A character that changes because of what you did is the product.

## The characters react to the day

| State | What the character does | Where |
|---|---|---|
| Morning, nothing done | ☀️ badge, "A fresh day for you two" | Today card |
| Habits left | caramel badge with the number left | Today card |
| Evening (21:00+), habits left | ⌛ badge with the number left | Today card, 21:00 reminder |
| All done | sage ✓ badge, a small hop and a success haptic | Today card |
| Both done | "You both did it. Day sealed 🎉" | Today card |

Logic: `App/Sources/Model/CoupleMood.swift` (pure, tested in `Tests/CoupleMoodTests.swift`).
Look: `MoodBust` in `App/Sources/Design/PactCard.swift`.

Poses (`stand`, `cheer`, `crossed`, `stretch`) carry the big moments: cheering on wins and milestones, arms
crossed while waiting, stretching at the start. Use them; don't add new poses without new art.

## Rules

1. **Rounded and soft.** Capsules, circles, corner radius 16–24. No sharp corners.
2. **Colours you own** (`docs/BRAND.md`): cream, espresso, caramel, sage. **Coral only for wins** (streaks,
   ranks, celebrations). Sage = done. Caramel = in progress / to do.
3. **One job per screen.** One primary button (espresso capsule). The most important thing is the biggest thing.
4. **One system.** Outfit only; titles 26–34 pt bold, body 15–17 pt; cards white, radius 20; 20 pt side margins;
   SF Symbols only; touch targets at least 44 pt.
5. **Motion settles like real objects.** Springs, small hops, breathing. Always calm with Reduce Motion on.
6. **Celebrate wins big.** Finishing the day, a streak milestone, a rank-up: characters cheer, haptic, coral.

## Voice: a person, not a to-do app

- Talk to the couple, by name: "Maya's done. You've got 2 left 👀", not "2 rules left today."
- Say **habits**, not rules. Short. At most one emoji. Never guilt, never shout.
- Design the moments AI skips: empty states, errors, wins. An error says what happened and what to do.

## Where people actually are

The widget, the Lock Screen (Live Activity) and notifications are often the whole product.
- **Widgets and Live Activity:** one number, one action, readable in two seconds. Show the characters' mood.
- **Notifications:** specific, well timed, human. Mention the partner when it's true ("Maya's done and waiting 👀").
  Never more than one nudge a day about the same thing.

## Signature moment: "Day sealed"

When both of you finish every habit of the day: full screen, both characters cheering, confetti, the title in
coral, the streak with the living flame, "See you tomorrow". Once per day per phone, never stacked on another
celebration (`AppModel+DaySealed.swift`, `DaySealedView.swift`; debug menu → "Show Day sealed").

## On the Home Screen

The couple widgets put a sage ✓ on whoever finished today (`DoneBadge` in `Widgets/CouplesWidgets.swift`).

## Next steps (not built yet)

- The characters' mood on the Live Activity.
- Rank-ups that change how the characters look (an earned accessory or frame).
