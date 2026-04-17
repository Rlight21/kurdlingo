import XCTest
@testable import Kurdlingo

final class FSRSTests: XCTestCase {

    var scheduler: FSRSScheduler!

    override func setUp() {
        super.setUp()
        scheduler = FSRSScheduler()
    }

    // MARK: - Helpers

    private func newCard(id: String = "test-card") -> FSRSCard {
        FSRSCard(id: id, dueDate: Date())
    }

    private func now() -> Date { Date() }

    // MARK: - Test 1: New card + Again → learning, due ~1 min

    func testNewCard_Again_BecomesLearning() {
        let card = newCard()
        let result = scheduler.scheduleReview(card, rating: .again, now: now())
        XCTAssertEqual(result.card.state, .learning)
        let secondsUntilDue = result.card.dueDate.timeIntervalSince(now())
        XCTAssertGreaterThan(secondsUntilDue, 30)
        XCTAssertLessThan(secondsUntilDue, 120)
    }

    // MARK: - Test 2: New card + Good → learning, due ~10 min

    func testNewCard_Good_BecomesLearning_Due10Min() {
        let card = newCard()
        let fixedNow = now()
        let result = scheduler.scheduleReview(card, rating: .good, now: fixedNow)
        XCTAssertEqual(result.card.state, .learning)
        let secondsUntilDue = result.card.dueDate.timeIntervalSince(fixedNow)
        XCTAssertGreaterThan(secondsUntilDue, 5 * 60)
        XCTAssertLessThan(secondsUntilDue, 15 * 60)
    }

    // MARK: - Test 3: New card + Easy → review, due > 1 day

    func testNewCard_Easy_BecomesReview_DueMoreThan1Day() {
        let card = newCard()
        let fixedNow = now()
        let result = scheduler.scheduleReview(card, rating: .easy, now: fixedNow)
        XCTAssertEqual(result.card.state, .review)
        let daysUntilDue = result.card.dueDate.timeIntervalSince(fixedNow) / 86400
        XCTAssertGreaterThanOrEqual(daysUntilDue, 1.0)
    }

    // MARK: - Test 4: Learning card + Good → review, due > 1 day

    func testLearningCard_Good_BecomesReview() {
        var card = newCard()
        let fixedNow = now()
        // Transition to learning first
        let after1 = scheduler.scheduleReview(card, rating: .again, now: fixedNow)
        card = after1.card
        // Now rate Good
        let after2 = scheduler.scheduleReview(card, rating: .good, now: fixedNow)
        XCTAssertEqual(after2.card.state, .review)
        let daysUntilDue = after2.card.dueDate.timeIntervalSince(fixedNow) / 86400
        XCTAssertGreaterThanOrEqual(daysUntilDue, 1.0)
    }

    // MARK: - Test 5: Review card + Good → stability increases

    func testReviewCard_Good_StabilityIncreases() {
        var card = newCard()
        let fixedNow = now()
        // Get to review state
        card = scheduler.scheduleReview(card, rating: .easy, now: fixedNow).card
        let stabBefore = card.stability

        // Simulate time passing — 2 days later
        let twoDaysLater = fixedNow.addingTimeInterval(2 * 86400)
        let result = scheduler.scheduleReview(card, rating: .good, now: twoDaysLater)
        XCTAssertGreaterThan(result.card.stability, stabBefore)
    }

    // MARK: - Test 6: Review card + Again → relearning

    func testReviewCard_Again_BecomesRelearning() {
        var card = newCard()
        let fixedNow = now()
        card = scheduler.scheduleReview(card, rating: .easy, now: fixedNow).card
        let twoDaysLater = fixedNow.addingTimeInterval(2 * 86400)
        let result = scheduler.scheduleReview(card, rating: .again, now: twoDaysLater)
        XCTAssertEqual(result.card.state, .relearning)
    }

    // MARK: - Test 7: Difficulty clamps to [1, 10]

    func testDifficulty_ClampedTo1_10() {
        // Rate Again repeatedly to push difficulty toward max
        var card = newCard()
        let fixedNow = now()
        for _ in 0..<20 {
            card = scheduler.scheduleReview(card, rating: .again, now: fixedNow).card
        }
        XCTAssertGreaterThanOrEqual(card.difficulty, 1.0)
        XCTAssertLessThanOrEqual(card.difficulty, 10.0)

        // Rate Easy repeatedly to push difficulty toward min
        card = newCard()
        for _ in 0..<20 {
            card = scheduler.scheduleReview(card, rating: .easy, now: fixedNow).card
        }
        XCTAssertGreaterThanOrEqual(card.difficulty, 1.0)
        XCTAssertLessThanOrEqual(card.difficulty, 10.0)
    }

    // MARK: - Test 8: Stability always >= 0

    func testStability_AlwaysNonNegative() {
        var card = newCard()
        let fixedNow = now()
        let ratings: [Rating] = [.again, .hard, .good, .easy, .again, .again, .good]
        for rating in ratings {
            card = scheduler.scheduleReview(card, rating: rating, now: fixedNow).card
            XCTAssertGreaterThanOrEqual(card.stability, 0.0, "Stability went negative after rating \(rating)")
        }
    }

    // MARK: - Test 9: nextInterval minimum is 1 day for review state

    func testNextInterval_MinimumOneDay() {
        var card = newCard()
        let fixedNow = now()
        // Get to review via Easy (largest initial interval)
        card = scheduler.scheduleReview(card, rating: .easy, now: fixedNow).card
        XCTAssertEqual(card.state, .review)
        let days = card.dueDate.timeIntervalSince(fixedNow) / 86400
        XCTAssertGreaterThanOrEqual(days, 1.0)
    }

    // MARK: - Test 10: scheduleReview is deterministic

    func testScheduleReview_IsDeterministic() {
        let card = newCard(id: "deterministic-test")
        let fixedDate = Date(timeIntervalSince1970: 1_700_000_000)

        let r1 = scheduler.scheduleReview(card, rating: .good, now: fixedDate)
        let r2 = scheduler.scheduleReview(card, rating: .good, now: fixedDate)

        XCTAssertEqual(r1.card.stability,   r2.card.stability)
        XCTAssertEqual(r1.card.difficulty,  r2.card.difficulty)
        XCTAssertEqual(r1.card.dueDate,     r2.card.dueDate)
        XCTAssertEqual(r1.card.state,       r2.card.state)
        XCTAssertEqual(r1.card.reviewCount, r2.card.reviewCount)
    }
}
