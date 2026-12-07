# E02-T01 · Define versioned event and retention contract

## Summary

**Role** engineer. **Depends on** [E01-T99](../../epic-01-daintree-agent-lifecycle/tickets/E01-T99-finalise.md).

## Tasks

Specify event schemas, required and optional fields, stable IDs, source and service timestamps, candidate/baseline role, corrections and attempt semantics. Agree permitted payloads, artifact store, retention period, retrieval and owner for each evidence source.

## Acceptance criteria

Pilot artifacts map to the contract with provenance. The contract distinguishes unknowns from failures and lists keys and expected outcomes for replay, conflict and a new attempt.

## Verification

Review the mapping against the prior pilot and check canonicalisation with representative fixtures.

## Notes

Use the [contract](../epic-02.contract.yaml) and the [findings synthesis](../findings/SYNTHESIS.md).
The [draft field mapping](../findings/03-pilot-field-comparison.md) records the shared fields, source identity and replay cases for review.

## Result

Draft field mapping recorded. The three Claude export cases were checked. Qualified VNRA mapping, canonicalisation and ticket acceptance are pending the Epic 01 handoff.
