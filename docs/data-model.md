# Data Model

## Overview

The current starter app uses a generic `Item` model. For this product, we need an assessment-centric model.

## Core Entities

### Assessment

Represents one completed or in-progress injury evaluation.

Suggested fields:

- `id: UUID`
- `createdAt: Date`
- `updatedAt: Date`
- `status: AssessmentStatus`
- `bodyArea: BodyArea`
- `bodySide: BodySide`
- `injuryTime: Date?`
- `mechanism: InjuryMechanism`
- `painScore: Int`
- `swellingLevel: SwellingLevel`
- `bruisingPresent: Bool`
- `canBearWeight: Bool?`
- `canUseLimbNormally: Bool?`
- `visibleDeformity: Bool`
- `openInjury: Bool`
- `numbnessOrTingling: Bool`
- `limbColdOrPale: Bool`
- `symptomsWorsening: Bool`
- `notes: String?`
- `photoPath: String?`
- `recommendation: TriageRecommendation`
- `recommendationReasons: [String]`

### AssessmentDraft

Transient in-memory structure for building an assessment before saving.

### RecommendationResult

Output of the rules engine.

Suggested fields:

- `category`
- `headline`
- `summary`
- `reasons`
- `nextSteps`
- `warningSigns`

## Supporting Enums

- `AssessmentStatus`
  `draft`, `completed`, `archived`
- `BodyArea`
  `ankle`, `foot`, `wrist`, `hand`, `knee`, `elbow`, `other_limb`
- `BodySide`
  `left`, `right`, `unknown`
- `InjuryMechanism`
  `twist`, `fall`, `direct_blow`, `sports`, `unknown`
- `SwellingLevel`
  `none`, `mild`, `moderate`, `severe`
- `TriageRecommendation`
  `urgent_now`, `care_within_24h`, `home_care_watch`

## Persistence Notes

- completed assessments should be saved locally
- drafts can be saved only if resume is needed
- image data should be stored in the app sandbox with a file path reference

## Data Retention

Default retention:

- keep saved assessments until the user deletes them
- offer `Delete Assessment`
- offer `Delete All Data`

## Example Swift Model Shape

```swift
struct AssessmentDraft {
    var bodyArea: BodyArea?
    var bodySide: BodySide?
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
    var notes: String = ""
    var photoPath: String?
}
```

## Migration Notes

When we replace `Item`, we should:

- remove the starter model
- create a new persisted assessment entity
- add previews with mock assessment data
