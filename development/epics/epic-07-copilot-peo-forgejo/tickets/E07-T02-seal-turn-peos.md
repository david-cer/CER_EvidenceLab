# E07-T02 · Seal one evidence object per supported turn

## Summary

**Role** engineer. **Inputs** Invented turns in two threads and a pinned EvidenceLab CLI. Qualify the live source mapping in E07-T01.

## Tasks

1. Draft the versioned turn payload with channel, thread and turn, scoped owner and known agent references, source or capture time, pinned pack, script and configuration versions, and the origin of each identifier. Identify the service as the capture writer.
2. Reuse EvidenceLab canonicalisation, content hashing and sealing to produce one evidence/0 assertion for each distinct fixture turn. Keep the stable source event key separate from the content-addressed object ID. Check exact replay, conflict and missing required data.
3. Allow only the scripted synthetic prompts and their approved fixture replies. Resolve exact prompt and reply bytes in the protected pack and seal their versioned references and canonical hashes. Reject unscripted input before sealing and keep its text out of service logs. Pin the schema path and hash alongside the example.
4. Include fixture source label observations for a labelled file, a successful response with no labels, and an unavailable or version-uncertain read. Keep the source document and its label observation linked.

## Acceptance criteria

- [ ] RULE-07-01 and RULE-07-02. Distinct fixtures across threads verify as distinct evidence objects. A replay preserves the first receipt and a conflicting replay preserves the original and yields an explicit finding.
- [ ] RULE-07-05. Approved references resolve and verify against their hashes. An unscripted input creates no turn object and its text is absent from the log and export.
- [ ] RULE-07-07. The projected label observation includes the approved authority and version evidence. An unverified read remains visibly distinct from a successful empty response.

## Verification

Run the CLI object verifier and the same-key, distinct-thread and conflicting-input cases. Record sample object IDs, schema hash and the profile.

## Notes

[E01-T01 sealing pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T01-capture-vnra.md) · [E02-T01 event identity](../../epic-02-vnra-capture-automation/tickets/E02-T01-define-capture-contract.md)

## Result

Pending. Fixture verification has not run.
