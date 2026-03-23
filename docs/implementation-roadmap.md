# Implementation Roadmap

## Build Order

We should implement in this order:

1. foundation and data model
2. onboarding and disclaimer
3. assessment flow
4. rules engine
5. results screen
6. history and persistence
7. optional photo capture
8. polish, testing, and launch prep

## Milestone 1: Foundation

- replace starter `Item` model
- create folders by feature and layer
- define enums and assessment draft types
- lower deployment target to a realistic iOS version

## Milestone 2: Intake Experience

- home screen
- disclaimer acceptance
- assessment stepper flow
- form state management

## Milestone 3: Triage Logic

- implement transparent rules engine
- attach reasons and next steps
- add urgent override path

## Milestone 4: Result and History

- result screen with recommendation cards
- save completed assessment
- history list
- detail screen

## Milestone 5: Device Features

- add photo picker or camera capture
- persist photo references
- improve guidance based on body area

## Milestone 6: Hardening

- unit tests
- UI tests
- copy review
- accessibility pass

## V1 Scope Lock

If we want a fast launch, we should not add before MVP release:

- HealthKit integration
- Vision or CoreML diagnosis
- backend sync
- telemedicine booking
- payments

## Phase 2 Ideas

- on-device image assistance
- Hindi and regional language support
- follow-up reminders
- referral partner handoff
- injury education content
