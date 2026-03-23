import Foundation

struct RecommendationResult: Codable, Equatable {
    let category: TriageRecommendation
    let headline: String
    let summary: String
    let reasons: [String]
    let nextSteps: [String]
    let warningSigns: [String]
}
