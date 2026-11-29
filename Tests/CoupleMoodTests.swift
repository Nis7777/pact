import XCTest
@testable import Pact

/// The characters' moods and the human line on Today (docs/DESIGN_LANGUAGE.md).
final class CoupleMoodTests: XCTestCase {
    func testLineCoversTheDay() {
        XCTAssertEqual(CoupleMood.line(me: .done, partner: .done, partnerName: "Maya"), "You both did it. Day sealed 🎉")
        XCTAssertEqual(CoupleMood.line(me: .done, partner: .going(left: 2), partnerName: "Maya"),
                       "You're done. Maya has 2 habits left 👀")
        XCTAssertEqual(CoupleMood.line(me: .done, partner: .fresh(left: 5), partnerName: "Maya"),
                       "You're done. Maya has 5 habits left 👀")
        XCTAssertEqual(CoupleMood.line(me: .going(left: 1), partner: .done, partnerName: "Maya"),
                       "Maya's done. You've got 1 habit left 👀")
        XCTAssertEqual(CoupleMood.line(me: .behind(left: 2), partner: .done, partnerName: "Maya"),
                       "Maya's done and waiting. 2 habits left, you've got this.")
        XCTAssertEqual(CoupleMood.line(me: .fresh(left: 4), partner: .fresh(left: 4), partnerName: "Maya"),
                       "A fresh day for you two. Let's go ☀️")
        XCTAssertEqual(CoupleMood.line(me: .going(left: 3), partner: .going(left: 2), partnerName: "Maya"),
                       "3 habits for you, 2 for Maya. Go team.")
        XCTAssertNil(CoupleMood.line(me: nil, partner: .done, partnerName: "Maya"))
    }

    func testNoPartnerName() {
        XCTAssertEqual(CoupleMood.line(me: .going(left: 1), partner: .done, partnerName: ""),
                       "Your partner's done. You've got 1 habit left 👀")
    }

    func testLeft() {
        XCTAssertEqual(MemberMood.fresh(left: 3).left, 3)
        XCTAssertEqual(MemberMood.done.left, 0)
        XCTAssertTrue(MemberMood.done.isDone)
    }
}
