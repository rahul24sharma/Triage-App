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

    func testUrgentRecommendationForOpenInjury() {
        var draft = makeBaselineDraft()
        draft.openInjury = true

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("There is an open wound near the injury."))
    }

    func testUrgentRecommendationForNumbnessOrTingling() {
        var draft = makeBaselineDraft()
        draft.numbnessOrTingling = true

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("There is numbness or tingling."))
    }

    func testUrgentRecommendationForVerySevereWorseningPain() {
        var draft = makeBaselineDraft()
        draft.painScore = 9
        draft.symptomsWorsening = true

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("Pain is very severe and symptoms are worsening."))
    }

    func testUpperLimbUnableToBearWeightDoesNotTriggerUrgentRecommendationByItself() {
        var draft = makeBaselineDraft()
        draft.bodyArea = .wrist
        draft.canBearWeight = false

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .homeCareWatch)
    }

    func testNearTermCareWhenNormalUseOfLimbIsLimited() {
        var draft = makeBaselineDraft()
        draft.canUseLimbNormally = false

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .careWithin24Hours)
        XCTAssertTrue(result.reasons.contains("Normal use of the limb is limited."))
    }

    func testNearTermCareWhenSymptomsAreWorsening() {
        var draft = makeBaselineDraft()
        draft.symptomsWorsening = true
        draft.painScore = 6

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .careWithin24Hours)
        XCTAssertTrue(result.reasons.contains("Symptoms are getting worse."))
    }

    func testNearTermCareForSevereSwellingAlone() {
        var draft = makeBaselineDraft()
        draft.swellingLevel = .severe

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .careWithin24Hours)
        XCTAssertTrue(result.reasons.contains("Swelling is moderate to severe."))
    }

    func testUrgentRecommendationOverridesNearTermSignals() {
        var draft = makeBaselineDraft()
        draft.openInjury = true
        draft.swellingLevel = .moderate
        draft.bruisingPresent = true
        draft.painScore = 7

        let result = engine.evaluate(draft)

        XCTAssertEqual(result.category, .urgentNow)
        XCTAssertTrue(result.reasons.contains("There is an open wound near the injury."))
        XCTAssertFalse(result.reasons.contains("Pain is high."))
    }

    func testHomeCareReasonsExplainPreservedFunctionAndMildSymptoms() {
        let result = engine.evaluate(makeBaselineDraft())

        XCTAssertEqual(result.category, .homeCareWatch)
        XCTAssertTrue(result.reasons.contains("You can still bear weight or the injury is not lower-limb weight-bearing dependent."))
        XCTAssertTrue(result.reasons.contains("Normal use is not completely limited."))
        XCTAssertTrue(result.reasons.contains("Swelling is none or mild."))
        XCTAssertTrue(result.reasons.contains("There is no visible bruising."))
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
