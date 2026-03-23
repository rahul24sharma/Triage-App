import Foundation

struct Assessment: Identifiable, Codable, Equatable {
    let id: UUID
    let createdAt: Date
    let updatedAt: Date
    let status: AssessmentStatus
    let bodyArea: BodyArea
    let bodySide: BodySide
    let injuryTime: Date?
    let mechanism: InjuryMechanism
    let painScore: Int
    let swellingLevel: SwellingLevel
    let bruisingPresent: Bool
    let canBearWeight: Bool?
    let canUseLimbNormally: Bool?
    let visibleDeformity: Bool
    let openInjury: Bool
    let numbnessOrTingling: Bool
    let limbColdOrPale: Bool
    let symptomsWorsening: Bool
    let notes: String
    let photoPath: String?
    let recommendation: TriageRecommendation?
    let recommendationReasons: [String]
}
