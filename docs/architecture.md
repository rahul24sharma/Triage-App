# Architecture

## Architecture Style

For V1, use a local-first SwiftUI app with a rules-based domain layer and SwiftData persistence.

Recommended architecture:

- presentation layer with SwiftUI
- view models for screen state and orchestration
- domain layer for assessment logic
- data layer for persistence and device services

## Module Boundaries

Even if we keep one Xcode target initially, code should be organized by feature and responsibility.

Suggested folders:

- `App`
- `Features/Assessment`
- `Features/Results`
- `Features/History`
- `Features/Onboarding`
- `Domain/Models`
- `Domain/Rules`
- `Data/Persistence`
- `Data/Services`
- `DesignSystem`

## Key Components

### App Layer

- app entry point
- dependency container
- app-wide navigation

### Feature Layer

- onboarding and disclaimer screens
- assessment questionnaire screens
- photo capture flow
- recommendation screen
- history and detail screens

### Domain Layer

- assessment entities
- enums for body area, symptom severity, and recommendation type
- rule evaluation engine
- recommendation explanation generator

### Data Layer

- SwiftData models and mapping
- photo storage manager
- permissions service
- future HealthKit adapter

## Dependency Direction

- SwiftUI views depend on view models
- view models depend on domain services
- domain services depend on protocols, not UI
- persistence and device services sit behind interfaces

## State Management

Recommended:

- `@State` for local transient UI
- `@Observable` view models for feature state
- one assessment draft object during intake
- immutable result object from the engine

## Navigation

Prefer a simple stack-based flow for V1:

- home
- assessment questions
- optional photo
- result
- history
- detail

## Device Services

V1:

- camera or photo picker
- local file storage
- local persistence

Later:

- HealthKit
- Vision and CoreML
- deep linking to telemedicine partners

## Persistence Strategy

- store structured assessment data in SwiftData
- store image file paths, not large blobs, when possible
- keep deletion simple and user-controlled

## Observability

For V1 without backend:

- lightweight local debug logging in development
- no sensitive analytics payloads

Later:

- privacy-safe product analytics
- crash reporting

## Example Runtime Data Flow

1. User enters answers in the assessment flow.
2. View model updates an in-memory draft.
3. Draft is submitted to the triage engine.
4. Engine returns recommendation and reasons.
5. View model saves completed assessment to persistence.
6. Result screen renders recommendation and next steps.
