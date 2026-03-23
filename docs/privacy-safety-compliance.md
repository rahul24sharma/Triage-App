# Privacy, Safety, and Compliance

## Safety Position

The app must present itself as informational triage support, not medical diagnosis.

## Core Safety Principles

- always bias toward safety in ambiguous cases
- never downplay red flags
- explain limitations clearly
- keep urgent escalation one tap away

## Required Disclaimer Themes

- this app does not diagnose fractures
- this app does not replace a clinician
- severe symptoms require urgent medical attention
- recommendations are based on user-reported answers

## In-App Safety Requirements

- show disclaimer before first assessment
- repeat short safety copy on result screen
- show emergency guidance whenever urgent red flags are selected
- avoid reassuring language when symptoms are severe

## Privacy Posture For V1

- no account required
- no backend required
- data stored locally on device
- photos remain on device unless the user explicitly shares them

## Sensitive Data Handling

- minimize free-text collection
- collect only assessment-relevant data
- do not store unnecessary identifiers
- allow users to delete all local data

## Permissions

Possible permissions in V1:

- camera
- photo library, if photo import is supported

Permissions later:

- HealthKit

## App Store and Regulatory Notes

We should avoid claims like:

- detect fractures with high accuracy
- diagnose sprains automatically
- replace X-ray or clinician review

We should use language like:

- triage guidance
- symptom assessment
- care recommendation support

## Clinical Review Need

Before public launch, decision rules and disclaimer copy should be reviewed by a qualified medical professional.

## Localization and Context

Because the launch is India-oriented:

- keep language simple and direct
- include non-ER escalation wording where appropriate
- refer broadly to urgent care, hospital, orthopedic clinic, or doctor evaluation
