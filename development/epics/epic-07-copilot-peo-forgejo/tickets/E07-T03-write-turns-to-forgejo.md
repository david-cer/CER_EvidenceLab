# E07-T03 · Record supported Copilot turns in Forgejo

## Summary

**Role** engineer. **Depends on** [E07-T01](E07-T01-qualify-copilot-source.md) and [E07-T02](E07-T02-seal-turn-peos.md).

## Tasks

1. Configure the dedicated private Forgejo demo repository and the backend write credential. Record the custodian, retention and latency target. Use stable PEO filenames and byte-preserving Git settings.
2. Wire the qualified action to the writer. Seal the reply that the action will return, commit the exact PEO and confirm the commit at the Forgejo remote before returning the saved reply, object/commit receipt and authorised detail link.
3. Serialize writes for the small demo. On retry, recover the existing validated event or continue a pending write. Check for a commit already present after an ambiguous remote acknowledgement. Preserve the original on conflict and report an unconfirmed write honestly in the chat.
4. Provide a final store/0 export covering the committed PEOs and its development checkpoint. Hold the checkpoint and public key separately for verification.

## Acceptance criteria

- [ ] RULE-07-02. Two distinct supported turns in different threads create distinct PEOs, and identical replay returns the original PEO and receipt.
- [ ] RULE-07-03. The live action's confirmable response points to exact PEO bytes in Forgejo. A simulated unavailable write produces visible failure status. A fresh clone verifies against the pinned checkpoint.
- [ ] RULE-07-05. Operational credentials stay with the backend. The approved synthetic projection is preserved byte for byte.

## Verification

Run the captured live turn, an exact replay, a conflict and a write interruption. Compare PEO IDs and commit count, then verify a fresh clone. Record the branch, commit, latency, schema, checkpoint and role used.

## Notes

[E01-T08 publication pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T08-publish-pilot-export.md) · [E02-T03 replay cases](../../epic-02-vnra-capture-automation/tickets/E02-T03-test-replay-and-lineage.md)

## Result

Pending. Live write and replay checks have not run.
