# Sprain vs Fracture Triage App Docs

This folder is the working blueprint for the first version of the app.

## Goals

- define the product clearly before implementation
- keep the first release safe, local-first, and simple
- document what we will build now versus later
- make feature-by-feature implementation easier

## Document Map

- `product-requirements.md`
  Product vision, audience, goals, scope, and MVP definition.
- `user-flows.md`
  End-to-end user journeys, screen flow, and states.
- `architecture.md`
  iOS app architecture, module boundaries, services, and dependencies.
- `data-model.md`
  App entities, storage model, persistence choices, and sample schemas.
- `decision-engine.md`
  Rules-based triage engine design for the first release.
- `privacy-safety-compliance.md`
  Safety principles, privacy posture, disclaimers, and operating constraints.
- `testing-release-plan.md`
  Testing strategy, QA checklist, and launch readiness plan.
- `implementation-roadmap.md`
  Milestones, build order, and step-by-step execution plan.

## Product Direction

The app should launch as a triage support tool, not a diagnosis tool.

The first release answers:

- should the user seek urgent care now?
- should the user get assessed within 24 hours?
- is home care potentially reasonable with clear warning signs?

The first release should not claim:

- confirmed fracture detection
- medical diagnosis from camera alone
- clinical-grade prediction accuracy without validation

## Build Principles

- on-device first
- conservative medical recommendations
- clear escalation paths
- fast intake, minimal typing
- trust and clarity over novelty
