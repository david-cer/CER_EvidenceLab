# E07-T99 · Run and verify the PoC B demo

## Summary

**Role** reviewer independent of capture and publication. **Depends on** [E07-T04](E07-T04-build-entra-reader.md).

## Tasks

1. Run two supported turns in each of two fresh Copilot threads with the approved synthetic pack. Check the user-visible reply and evidence link after each turn. Record the four PEO IDs, commit receipts, thread IDs and elapsed write times.
2. Verify own access, approved Entra group access and denial for a signed-in nonmember. Repeat one source turn through the test harness and exercise an unavailable writer. Record the visible status and the before/after PEO count.
3. Clone the pinned Forgejo commit using reviewer access. Verify the signed export with the separately held checkpoint and public key. Trace each approved reply and its source to the corresponding PEO and commit without the original chat.
4. Record the contract checks, claim dispositions, reviewer, date, tool versions and exact revisions. Record stretch results when exercised.

## Acceptance criteria

- [ ] Four live supported turns result in four traceable PEOs. Replay and the failed-write path meet the expected count and receipt behaviour.
- [ ] The owner and group reviewer can open the log independently. The signed-in nonmember is denied.
- [ ] A fresh clone verifies and matches the separately held checkpoint and key. The reviewer can reproduce the saved reply link and evidence mapping.

## Verification

Follow the epic's demo sequence and record source, access, integrity, lineage and failure results. Validate the SPL and record the closure facts only when the corresponding checks have evidence.

## Notes

[E01-T99 fresh-clone pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T99-finalise.md) · [Epic 07 contract](../epic-07.contract.yaml)

## Result

Pending. Independent demo verification has not run.
