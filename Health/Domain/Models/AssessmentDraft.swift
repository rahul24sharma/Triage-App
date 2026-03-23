import Foundation

struct AssessmentDraft: Equatable {
    var bodyArea: BodyArea?
    var bodySide: BodySide = .unknown
    var injuryTime: Date?
    var mechanism: InjuryMechanism?
    var painScore: Int = 0
    var swellingLevel: SwellingLevel = .none
    var bruisingPresent = false
    var canBearWeight: Bool?
    var canUseLimbNormally: Bool?
    var visibleDeformity = false
    var openInjury = false
    var numbnessOrTingling = false
    var limbColdOrPale = false
    var symptomsWorsening = false
    var notes = ""
    var photoPath: String?

    var isCompleteForTriage: Bool {
        bodyArea != nil &&
        mechanism != nil &&
        canBearWeight != nil &&
        canUseLimbNormally != nil
    }

    func makeAssessment(
        recommendation: TriageRecommendation? = nil,
        recommendationReasons: [String] = []
    ) -> Assessment? {
        guard let bodyArea, let mechanism else {
            return nil
        }

        let now = Date()

        return Assessment(
            id: UUID(),
            createdAt: now,
            updatedAt: now,
            status: .completed,
            bodyArea: bodyArea,
            bodySide: bodySide,
            injuryTime: injuryTime,
            mechanism: mechanism,
            painScore: painScore,
            swellingLevel: swellingLevel,
            bruisingPresent: bruisingPresent,
            canBearWeight: canBearWeight,
            canUseLimbNormally: canUseLimbNormally,
            visibleDeformity: visibleDeformity,
            openInjury: openInjury,
            numbnessOrTingling: numbnessOrTingling,
            limbColdOrPale: limbColdOrPale,
            symptomsWorsening: symptomsWorsening,
            notes: notes,
            photoPath: photoPath,
            recommendation: recommendation,
            recommendationReasons: recommendationReasons
        )
    }
}
