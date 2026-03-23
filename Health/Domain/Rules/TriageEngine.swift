import Foundation

struct TriageEngine {
    func evaluate(_ draft: AssessmentDraft) -> RecommendationResult {
        if isUrgent(draft) {
            return RecommendationResult(
                category: .urgentNow,
                headline: "Seek urgent in-person care now",
                summary: "Your answers include one or more warning signs that can suggest a more serious injury.",
                reasons: urgentReasons(for: draft),
                nextSteps: [
                    "Go to urgent care, an emergency department, or an orthopedic clinic now.",
                    "Avoid putting more weight on the injury if walking is difficult.",
                    "Keep the injured area supported and limit movement until examined."
                ],
                warningSigns: standardWarningSigns
            )
        }

        if needsNearTermCare(draft) {
            return RecommendationResult(
                category: .careWithin24Hours,
                headline: "Get medical care within 24 hours",
                summary: "Your answers suggest this injury should be evaluated soon, even if it may not require emergency care.",
                reasons: nearTermReasons(for: draft),
                nextSteps: [
                    "Arrange a clinic, urgent care, or orthopedic visit within the next day.",
                    "Rest the area and reduce strain until you are evaluated.",
                    "Use ice and elevation if swelling is present and if comfortable."
                ],
                warningSigns: standardWarningSigns
            )
        }

        return RecommendationResult(
            category: .homeCareWatch,
            headline: "Home care may be reasonable for now",
            summary: "Your answers do not show the strongest warning signs, but you should keep monitoring symptoms closely.",
            reasons: homeCareReasons(for: draft),
            nextSteps: [
                "Rest the injured area and avoid painful activity.",
                "Use ice, compression, and elevation if swelling is present.",
                "Reassess or seek care sooner if pain, swelling, or function gets worse."
            ],
            warningSigns: standardWarningSigns
        )
    }

    private func isUrgent(_ draft: AssessmentDraft) -> Bool {
        draft.openInjury ||
        draft.visibleDeformity ||
        draft.limbColdOrPale ||
        draft.numbnessOrTingling ||
        draft.canBearWeight == false && isLowerLimb(draft.bodyArea) ||
        draft.painScore >= 9 && draft.symptomsWorsening
    }

    private func needsNearTermCare(_ draft: AssessmentDraft) -> Bool {
        draft.swellingLevel == .severe ||
        draft.swellingLevel == .moderate ||
        draft.bruisingPresent ||
        draft.canUseLimbNormally == false ||
        draft.symptomsWorsening ||
        draft.painScore >= 7
    }

    private func urgentReasons(for draft: AssessmentDraft) -> [String] {
        var reasons: [String] = []

        if draft.openInjury {
            reasons.append("There is an open wound near the injury.")
        }
        if draft.visibleDeformity {
            reasons.append("The injured area looks visibly deformed or out of place.")
        }
        if draft.limbColdOrPale {
            reasons.append("The limb looks cold or pale.")
        }
        if draft.numbnessOrTingling {
            reasons.append("There is numbness or tingling.")
        }
        if draft.canBearWeight == false && isLowerLimb(draft.bodyArea) {
            reasons.append("You cannot bear weight on a lower-limb injury.")
        }
        if draft.painScore >= 9 && draft.symptomsWorsening {
            reasons.append("Pain is very severe and symptoms are worsening.")
        }

        return reasons
    }

    private func nearTermReasons(for draft: AssessmentDraft) -> [String] {
        var reasons: [String] = []

        if draft.swellingLevel == .severe || draft.swellingLevel == .moderate {
            reasons.append("Swelling is moderate to severe.")
        }
        if draft.bruisingPresent {
            reasons.append("There is visible bruising.")
        }
        if draft.canUseLimbNormally == false {
            reasons.append("Normal use of the limb is limited.")
        }
        if draft.symptomsWorsening {
            reasons.append("Symptoms are getting worse.")
        }
        if draft.painScore >= 7 {
            reasons.append("Pain is high.")
        }

        return reasons
    }

    private func homeCareReasons(for draft: AssessmentDraft) -> [String] {
        var reasons: [String] = []

        if draft.canBearWeight != false {
            reasons.append("You can still bear weight or the injury is not lower-limb weight-bearing dependent.")
        }
        if draft.canUseLimbNormally != false {
            reasons.append("Normal use is not completely limited.")
        }
        if draft.swellingLevel == .none || draft.swellingLevel == .mild {
            reasons.append("Swelling is none or mild.")
        }
        if !draft.bruisingPresent {
            reasons.append("There is no visible bruising.")
        }

        return reasons.isEmpty ? ["No major warning signs were reported in the intake."] : reasons
    }

    private func isLowerLimb(_ bodyArea: BodyArea?) -> Bool {
        bodyArea == .ankle || bodyArea == .foot || bodyArea == .knee
    }

    private var standardWarningSigns: [String] {
        [
            "Seek care sooner if the limb becomes cold, pale, numb, or more swollen.",
            "Get urgent help if pain becomes severe or the shape of the limb changes.",
            "Do not wait if you cannot safely use the limb or symptoms rapidly worsen."
        ]
    }
}
