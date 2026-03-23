import XCTest
@testable import Health

final class TriageEngineTests: XCTestCase {
    private let engine = TriageEngine()

    func testUrgentRecommendationForVisibleDeformity() {
        var draft = makeBaselineDraft()
        draft.visibleDeformity = true

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("The injured area looks visibly deformed or out of place."))
    }

    func testUrgentRecommendationForLowerLimbUnableToBearWeight() {
        var draft = makeBaselineDraft()
        draft.bodyArea = .ankle
        draft.canBearWeight = false

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("You cannot bear weight on a lower-limb injury."))
    }

    func testNearTermCareForModerateSwellingAndBruising() {
        var draft = makeBaselineDraft()
        draft.swellingLevel = .moderate
        draft.bruisingPresent = true

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .careWithin24Hours)
        XCTAssertTrue(result.reasons.contains("Swelling is moderate to severe."))
        XCTAssertTrue(result.reasons.contains("There is visible bruising."))
    }

    func testNearTermCareForHighPainWithoutUrgentFlags() {
        var draft = makeBaselineDraft()
        draft.painScore = 7

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .careWithin24Hours)
        XCTAssertTrue(result.reasons.contains("Pain is high."))
    }

    func testHomeCareWhenSymptomsAreMildAndFunctionIsPreserved() {
        let draft = makeBaselineDraft()

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .homeCareWatch)
        XCTAssertTrue(result.reasons.contains("Swelling is none or mild."))
        XCTAssertTrue(result.reasons.contains("There is no visible bruising."))
    }

    func testUrgentRecommendationForColdPaleLimbOverridesOtherAnswers() {
        var draft = makeBaselineDraft()
        draft.limbColdOrPale = true
        draft.painScore = 2

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("The limb looks cold or pale."))
    }

    private func makeBaselineDraft() -> AssessmentDraft {
        var draft = AssessmentDraft()
        draft.bodyArea = .wrist
        draft.bodySide = .left
        draft.mechanism = .fall
        draft.painScore = 3
        draft.swellingLevel = .mild
        draft.bruisingPresent = false
        draft.canBearWeight = true
        draft.canUseLimbNormally = true
        draft.visibleDeformity = false
        draft.openInjury = false
        draft.numbnessOrTingling = false
        draft.limbColdOrPale = false
        draft.symptomsWorsening = false
        return draft
    }
}
