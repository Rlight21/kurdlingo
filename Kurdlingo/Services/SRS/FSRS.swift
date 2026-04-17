// FSRS v4 Spaced Repetition Scheduler
import Foundation

enum CardState: String, Codable {
    case newCard    = "new"
    case learning   = "learning"
    case review     = "review"
    case relearning = "relearning"
}

enum Rating: Int, Codable {
    case again = 1
    case hard  = 2
    case good  = 3
    case easy  = 4
}

struct FSRSParameters: Codable {
    var w0:  Double = 0.4072
    var w1:  Double = 1.1829
    var w2:  Double = 3.1262
    var w3:  Double = 7.9334
    var w4:  Double = 7.1949
    var w5:  Double = 0.5345
    var w6:  Double = 1.4604
    var w7:  Double = 0.1030
    var w8:  Double = 1.9395
    var w9:  Double = 0.1100
    var w10: Double = 0.2900
    var w11: Double = 2.6100
    var w12: Double = 0.0100
    var w13: Double = 0.9000
    var w14: Double = 0.2000
    var w15: Double = 1.0000
    var w16: Double = 1.0000
    var requestedRetention: Double = 0.9
    var maximumInterval:    Int    = 36500

    func initialStability(_ rating: Rating) -> Double {
        switch rating {
        case .again: return w0
        case .hard:  return w1
        case .good:  return w2
        case .easy:  return w3
        }
    }

    var difficultyMeanReversionTarget: Double { w4 - w6 * Double(4 - 3) }
}

struct FSRSCard: Codable {
    let id:              String
    var stability:       Double    = 0.0
    var difficulty:      Double    = 5.0
    var retrievability:  Double    = 0.0
    var dueDate:         Date
    var lastReview:      Date?     = nil
    var reviewCount:     Int       = 0
    var lapseCount:      Int       = 0
    var state:           CardState = .newCard
    var elapsedDays:     Int       = 0

    func copyWith(stability: Double? = nil, difficulty: Double? = nil,
                  retrievability: Double? = nil, dueDate: Date? = nil,
                  lastReview: Date? = nil, reviewCount: Int? = nil,
                  lapseCount: Int? = nil, state: CardState? = nil,
                  elapsedDays: Int? = nil) -> FSRSCard {
        var copy = self
        if let v = stability      { copy.stability      = v }
        if let v = difficulty     { copy.difficulty     = v }
        if let v = retrievability { copy.retrievability = v }
        if let v = dueDate        { copy.dueDate        = v }
        if let v = lastReview     { copy.lastReview     = v }
        if let v = reviewCount    { copy.reviewCount    = v }
        if let v = lapseCount     { copy.lapseCount     = v }
        if let v = state          { copy.state          = v }
        if let v = elapsedDays    { copy.elapsedDays    = v }
        return copy
    }

    func daysSinceLastReview(_ now: Date) -> Int {
        guard let lastReview else { return 0 }
        return Calendar.current.dateComponents([.day], from: lastReview, to: now).day ?? 0
    }
}

struct ReviewLog: Codable {
    let cardId: String; let rating: Rating; let stateBefore: CardState
    let stability: Double; let difficulty: Double; let retrievability: Double
    let scheduledDays: Int; let reviewedAt: Date
}

struct SchedulingResult {
    let card: FSRSCard
    let reviewLog: ReviewLog
}

final class FSRSScheduler {
    let params: FSRSParameters
    init(parameters: FSRSParameters = FSRSParameters()) { self.params = parameters }

    func calculateRetrievability(_ card: FSRSCard, now: Date) -> Double {
        if card.state == .newCard || card.lastReview == nil { return 0.0 }
        let t = Double(card.daysSinceLastReview(now))
        let s = card.stability
        if s <= 0 { return 0.0 }
        return pow(1.0 + t / (9.0 * s), -1.0)
    }

    func scheduleReview(_ card: FSRSCard, rating: Rating, now: Date? = nil) -> SchedulingResult {
        let reviewedAt = now ?? Date()
        let r = calculateRetrievability(card, now: reviewedAt)
        let updated: FSRSCard
        switch card.state {
        case .newCard:              updated = scheduleNew(card, rating: rating, reviewedAt: reviewedAt)
        case .learning, .relearning: updated = scheduleLearning(card, rating: rating, reviewedAt: reviewedAt, r: r)
        case .review:               updated = scheduleReviewState(card, rating: rating, reviewedAt: reviewedAt, r: r)
        }
        let scheduledDays = Calendar.current.dateComponents([.day], from: reviewedAt, to: updated.dueDate).day ?? 0
        let log = ReviewLog(cardId: card.id, rating: rating, stateBefore: card.state,
                            stability: updated.stability, difficulty: updated.difficulty,
                            retrievability: r, scheduledDays: scheduledDays, reviewedAt: reviewedAt)
        return SchedulingResult(card: updated, reviewLog: log)
    }

    private func scheduleNew(_ card: FSRSCard, rating: Rating, reviewedAt: Date) -> FSRSCard {
        let s = params.initialStability(rating)
        let d = initialDifficulty(rating)
        let nextState: CardState; let due: Date
        switch rating {
        case .again: nextState = .learning; due = reviewedAt.addingTimeInterval(1 * 60)
        case .hard:  nextState = .learning; due = reviewedAt.addingTimeInterval(5 * 60)
        case .good:  nextState = .learning; due = reviewedAt.addingTimeInterval(10 * 60)
        case .easy:  nextState = .review;   due = reviewedAt.addingTimeInterval(Double(nextInterval(s)) * 86400)
        }
        return card.copyWith(stability: s, difficulty: d, retrievability: 1.0, dueDate: due,
                             lastReview: reviewedAt, reviewCount: card.reviewCount + 1,
                             state: nextState, elapsedDays: 0)
    }

    private func scheduleLearning(_ card: FSRSCard, rating: Rating, reviewedAt: Date, r: Double) -> FSRSCard {
        let d = updateDifficulty(card.difficulty, rating: rating)
        var s = card.stability; var nextState = card.state; let due: Date
        switch rating {
        case .again: due = reviewedAt.addingTimeInterval(10 * 60)
        case .hard:  due = reviewedAt.addingTimeInterval(20 * 60)
        case .good:  nextState = .review; s = max(s, 1.0); due = reviewedAt.addingTimeInterval(Double(nextInterval(s)) * 86400)
        case .easy:  nextState = .review; s = s * params.w11; due = reviewedAt.addingTimeInterval(Double(nextInterval(s)) * 86400)
        }
        return card.copyWith(stability: s, difficulty: d, retrievability: r, dueDate: due,
                             lastReview: reviewedAt, reviewCount: card.reviewCount + 1,
                             state: nextState, elapsedDays: card.daysSinceLastReview(reviewedAt))
    }

    private func scheduleReviewState(_ card: FSRSCard, rating: Rating, reviewedAt: Date, r: Double) -> FSRSCard {
        let t = card.daysSinceLastReview(reviewedAt)
        let d = updateDifficulty(card.difficulty, rating: rating)
        var s: Double; let nextState: CardState; let due: Date; var lapseCount = card.lapseCount
        if rating == .again {
            s = stabilityAfterForgetting(card.stability, d: d, r: r)
            nextState = .relearning; lapseCount += 1
            due = reviewedAt.addingTimeInterval(10 * 60)
        } else {
            s = stabilityAfterRecall(card.stability, d: d, r: r, rating: rating)
            s = min(max(s, 1.0), Double(params.maximumInterval))
            nextState = .review
            due = reviewedAt.addingTimeInterval(Double(nextInterval(s)) * 86400)
        }
        return card.copyWith(stability: s, difficulty: d, retrievability: r, dueDate: due,
                             lastReview: reviewedAt, reviewCount: card.reviewCount + 1,
                             lapseCount: lapseCount, state: nextState, elapsedDays: t)
    }

    private func stabilityAfterRecall(_ s: Double, d: Double, r: Double, rating: Rating) -> Double {
        let modifier: Double = switch rating { case .hard: params.w10; case .easy: params.w11; default: 1.0 }
        let growth = exp(params.w7) * (11.0 - d) * pow(s, -params.w8) * (exp(params.w9 * (1.0 - r)) - 1.0) * modifier
        return s * (1.0 + growth)
    }

    private func stabilityAfterForgetting(_ s: Double, d: Double, r: Double) -> Double {
        params.w12 * pow(d, -params.w14) * (pow(s + 1.0, params.w13) - 1.0) * exp(params.w15 * (1.0 - r))
    }

    private func updateDifficulty(_ d: Double, rating: Rating) -> Double {
        let anchor = params.difficultyMeanReversionTarget
        let delta  = params.w6 * (Double(rating.rawValue) - 3.0)
        return min(max(params.w5 * anchor + (1.0 - params.w5) * (d - delta), 1.0), 10.0)
    }

    private func nextInterval(_ s: Double) -> Int {
        let r = params.requestedRetention
        return min(max(Int(((9.0 * s) / (1.0 / r - 1.0)).rounded()), 1), params.maximumInterval)
    }

    private func initialDifficulty(_ rating: Rating) -> Double {
        min(max(params.w4 - params.w6 * (Double(rating.rawValue) - 3.0), 1.0), 10.0)
    }
}
