# User Flows

## Core User Journey

1. User opens the app.
2. User sees a clear disclaimer and the app purpose.
3. User starts a new assessment.
4. User selects injured body region.
5. User answers guided questions.
6. User optionally adds a photo.
7. App evaluates rules and shows a recommendation.
8. User can save the assessment and review care advice.
9. User can start a follow-up assessment later.

## Entry Screen

Purpose:

- explain what the app does
- explain what it does not do
- offer a single clear CTA

Primary actions:

- `Start Assessment`
- `View Past Assessments`
- `Emergency Help`

## Assessment Flow

Suggested steps:

1. Body area
2. Injury timing
3. Injury mechanism
4. Pain and swelling
5. Function check
6. Red flag check
7. Optional photo
8. Recommendation

## Example Questions

- Where is the injury?
- Did the injury happen within the last 48 hours?
- Did you fall, twist, or receive a direct blow?
- Can you stand or walk four steps?
- Can you move the joint normally?
- Is there visible deformity?
- Is there severe swelling?
- Is there numbness, tingling, or coldness?
- Is there an open wound or exposed bone?

## Recommendation Screen

Must include:

- recommendation headline
- short explanation
- why the app reached this result
- immediate actions
- warning signs to watch
- save or reassess actions

## History Flow

User can:

- view previous assessments
- open past results
- compare symptom progression
- delete local records

## Failure and Edge States

- user exits mid-assessment
- missing required answer
- photo permission denied
- local storage unavailable
- app update changes rules

## Emergency Override Flow

At any point, if the user reports:

- open fracture
- obvious deformity
- severe numbness
- limb looks pale or cold
- uncontrollable pain

Then the app should immediately surface urgent care guidance before finishing normal intake.

## Follow-Up Flow

1. User opens prior assessment.
2. User taps `Reassess`.
3. Prior answers prefill where safe.
4. User reports symptom changes.
5. App updates recommendation.
