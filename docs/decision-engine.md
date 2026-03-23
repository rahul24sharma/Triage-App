# Decision Engine

## Purpose

The first release should use a transparent rules engine, not ML.

Why:

- easier to review
- easier to test
- safer to explain
- faster to launch

## Engine Responsibilities

- evaluate red flags first
- apply conservative functional rules
- generate a recommendation category
- produce human-readable reasons
- attach standard next-step advice

## Evaluation Order

1. emergency or urgent red flags
2. high-risk mechanism and severe function loss
3. moderate-risk symptoms requiring near-term care
4. low-risk home-care bucket

## High-Priority Red Flags

Any one of these should strongly push to `urgent_now`:

- open wound with suspected bone injury
- visible deformity
- limb is cold, pale, or poorly perfused
- severe numbness or loss of sensation
- cannot bear weight after lower-limb injury
- extreme swelling with rapidly worsening pain

## Moderate-Risk Rules

These usually map to `care_within_24h`:

- moderate or severe swelling
- significant bruising after fall or direct blow
- pain with limited use but no deformity
- persistent inability to use the limb normally
- worsening symptoms since injury

## Lower-Risk Rules

These may map to `home_care_watch`:

- mild pain
- mild swelling
- no deformity
- no red flags
- can bear weight or use limb normally

## Output Contract

Example structure:

```swift
struct RecommendationResult {
    let category: TriageRecommendation
    let headline: String
    let summary: String
    let reasons: [String]
    let nextSteps: [String]
    let warningSigns: [String]
}
```

## Explainability Requirement

Every recommendation must include:

- top reasons
- what symptoms changed the risk level
- when the user should override the recommendation and seek care

## Example Pseudocode

```text
if openInjury or visibleDeformity or limbColdOrPale:
    return urgent_now

if lowerLimb and canBearWeight == false:
    return urgent_now

if numbnessOrTingling or severeSwelling or symptomsWorsening:
    return care_within_24h

if mildSymptoms and normalFunction:
    return home_care_watch

otherwise:
    return care_within_24h
```

## Future Evolution

Later we can add:

- area-specific rules like ankle or wrist decision support
- photo quality checks
- ML-assisted signal weighting
- model comparison against labeled cases
