# E07-T99 · Run and verify the PoC B demo

## Summary

**Role** reviewer independent of capture and publication. **Depends on** [E07-T03 live writes](E07-T03-write-turns-to-forgejo.md) and [E07-T04 read view](E07-T04-build-entra-reader.md).

## Tasks

1. Run two supported turns in each of two fresh Copilot threads with the approved synthetic pack. Check the user-visible reply and evidence link after each turn. Record the four turn object IDs, log revision receipts, thread IDs and elapsed write times. Trace one labelled source document from the displayed detail to its version and Graph label observation.
2. Verify own access, approved Entra group access and record-level denial for a signed-in nonmember. Check removal with a fresh token. If tenant assignment or Conditional Access is configured for the viewer, record its sign-in outcome separately. Replay one turn and test an unscripted prompt and a slow or unavailable writer. Record receipt status and before/after turn counts.
3. Show a confirmed write with Purview pending and verify the linked outcome once the audit result is available. Record the shared identifier, fields checked and audit delay. If the tenant correlation is unavailable, record the unverified outcome and identify any fixture results.
4. Retrieve a fresh export at the pinned log revision using reviewer access. For a Git-backed demo, check out the pinned commit from a fresh clone. Verify the signed export with the separately held checkpoint and public key. Trace the approved replies and parity outcomes to their evidence objects and revisions without the original chat.
5. Record the contract checks, claim dispositions, reviewer, date, tool versions and exact revisions. Record stretch results when exercised.

## Acceptance criteria

- [ ] Four live supported turns result in four traceable turn evidence objects. The displayed replies match the saved replies. Replay and the pending or failed-write paths meet the expected count and receipt behaviour.
- [ ] The owner and group reviewer can open the log independently. The signed-in nonmember is denied.
- [ ] RULE-07-05. The authorised view resolves the approved prompt and reply. The unscripted prompt creates no turn and its text is absent from the evidence export.
- [ ] RULE-07-06. Each write has a parity request. The reviewer checks pending and later outcome states and records whether live parity was verified.
- [ ] RULE-07-07. The labelled-file demonstration verifies one Graph label observation against the version used. Record the fixture result for an unverified read and any remaining tenant blocker for the live check.
- [ ] A fresh export verifies and matches the separately held checkpoint and key. The reviewer can reproduce the saved reply link and evidence mapping.
- [ ] RULE-07-08. The reviewer records the approved hosted route, retention and demo data boundary.

## Verification

Follow the epic's demo sequence and record source, access, integrity, lineage and failure results. Validate the SPL and record the closure facts only when the corresponding checks have evidence.

## Notes

[E01-T99 fresh-clone pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T99-finalise.md) · [Epic 07 contract](../epic-07.contract.yaml)

## Result

Pending. Independent demo verification has not run.
