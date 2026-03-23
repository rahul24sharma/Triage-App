# Product Requirements Document

## Product Name

Working name: `Health`

Candidate product name: `Sprain vs Fracture Triage`

## Problem

After a fall, twist, or impact, many users delay care because they are unsure whether the injury is likely minor or needs urgent evaluation. The uncertainty is especially costly when emergency care is expensive or difficult to access.

## Product Thesis

An iPhone app can guide users through a structured injury assessment and provide a conservative triage recommendation in minutes, using a clear questionnaire first and optional device data later.

## Positioning

This is a triage support app, not a diagnosis app.

Primary promise:

- quick guidance for whether to rest at home, book near-term care, or seek urgent help now

## Target Users

- adults evaluating their own recent limb injury
- parents or caregivers assessing a child before deciding next steps
- cost-sensitive users trying to avoid unnecessary urgent visits
- users in India for the initial product and messaging assumptions

## Primary Use Cases

- twisted ankle after walking, sports, or stairs
- wrist pain after a fall on an outstretched hand
- foot, hand, knee, or elbow injury after impact
- user wants a structured next-step recommendation

## Non-Goals For V1

- diagnosis of fracture type
- head injury triage
- chest or abdominal trauma triage
- open wound management
- automated image-based diagnosis
- telemedicine inside the app
- payment flows

## MVP Inputs

- injured body area
- side of body
- time since injury
- injury mechanism
- pain score
- swelling level
- bruising presence
- ability to bear weight or use the limb
- visible deformity
- numbness or tingling
- skin break or open injury
- worsening symptoms
- photo capture for reference only

## MVP Outputs

- triage recommendation
- confidence or rationale summary in plain language
- immediate next steps
- red flags that override all other logic
- symptom monitoring advice
- option to save assessment locally

## Recommendation Buckets

- `urgent_now`
  Strong red flags or severe functional limitation. User should seek urgent or emergency evaluation.
- `care_within_24h`
  User likely needs imaging or clinician assessment soon, but may not require emergency department care.
- `home_care_watch`
  Home care may be reasonable if symptoms stay stable and no red flags appear.

## Success Metrics

- intake completion rate
- time to recommendation
- percent of users who understand the result
- percent of users who tap escalation resources
- 7-day reassessment rate
- user-reported trust score

## Safety Metrics

- zero flows that suppress care when red flags are present
- no recommendation without disclaimer display
- all urgent recommendations include escalation guidance

## Constraints

- must work without backend for V1
- should preserve privacy by default
- should avoid unsupported medical claims
- must be easy to localize later

## Future Phases

- HealthKit context
- on-device photo quality checks
- validated CoreML assistance
- telemedicine referral handoff
- multilingual support
- clinic network integration
