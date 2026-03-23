# Testing and Release Plan

## Testing Strategy

We should verify both software correctness and triage safety behavior.

## Test Layers

### Unit Tests

Test:

- rules engine outcomes
- enum mapping
- assessment draft validation
- persistence mapping

### UI Tests

Test:

- onboarding and disclaimer flow
- end-to-end assessment completion
- emergency override behavior
- history save and reopen flow

### Manual QA

Test:

- copy clarity
- visual accessibility
- large text support
- dark and light appearance if supported
- permission-denied flows
- offline behavior

## Critical Scenarios

- ankle twist, mild pain, can walk
- ankle injury, cannot bear weight
- wrist fall, moderate swelling
- obvious deformity
- open wound
- numbness or pale limb
- worsening symptoms after initial home care

## Release Checklist

- disclaimer copy finalized
- recommendation copy finalized
- local persistence tested
- camera permission copy added
- delete-data path tested
- medical review completed
- App Store metadata reviewed for risky claims

## Post-Launch Monitoring

Without backend in V1, monitoring is limited. We should still gather:

- direct user feedback
- crash logs
- support issues
- qualitative confusion points

## Exit Criteria For MVP

- all recommendation categories tested
- no known crash on core journey
- red-flag flows verified manually
- product copy is consistent across screens
