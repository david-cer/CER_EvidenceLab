# E07-T02 · Seal one PEO per supported turn

## Summary

**Role** engineer. **Inputs** Invented turns in two threads and a pinned EvidenceLab CLI. Qualify the live source mapping in E07-T01.

## Tasks

1. Draft the versioned turn payload and document the supported source projection. Carry source channel, thread and turn, scoped owner and known agent references, capture or source time, prompt and reply, and available version and content hashes. Identify the service as the capture writer.
2. Reuse EvidenceLab canonicalisation, content hashing and sealing to produce one evidence/0 assertion for each distinct fixture turn. Keep the stable source event key separate from the content-addressed PEO ID. Check exact replay, conflict and missing required data.
3. Confirm the sealed values attribute the reply to the observed source. Limit the payload to approved synthetic content and references. Pin the schema path and hash alongside the example.

## Acceptance criteria

- [ ] RULE-07-01 and RULE-07-02. Distinct fixtures across threads verify as distinct PEOs. A replay preserves the first receipt and a conflicting replay preserves the original and yields an explicit finding.
- [ ] RULE-07-05. Fixture labels and approved projected fields survive sealing. Required identity and content references can be checked against the supplied capture.

## Verification

Run the CLI object verifier and the same-key, distinct-thread and conflicting-input cases. Record sample PEO IDs, schema hash and the profile.

## Notes

[E01-T01 sealing pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T01-capture-vnra.md) · [E02-T01 event identity](../../epic-02-vnra-capture-automation/tickets/E02-T01-define-capture-contract.md)

## Result

Pending. Fixture verification has not run.
