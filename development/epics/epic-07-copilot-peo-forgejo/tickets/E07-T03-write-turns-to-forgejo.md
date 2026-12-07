# E07-T03 · Record supported Copilot turns in Forgejo

## Summary

**Role** engineer. **Depends on** [E07-T01](E07-T01-qualify-copilot-source.md) and [E07-T02](E07-T02-seal-turn-peos.md).

## Tasks

1. Configure the dedicated private Forgejo demo repository and the backend write credential. Record the custodian, retention and latency target. Use stable object filenames and byte-preserving Git settings.
2. Wire the qualified action to the writer. Bind the Graph label observation to the source version the action consumes and record the read as unverified if access or version checks fail. Seal the reply and its source evidence. Commit the exact evidence object and its parity request together. Confirm the commit at the Forgejo remote before returning the saved reply, object ID, commit and authorised detail link. Keep the initiating request to the approved correlation fields.
3. Serialize writes for the small demo. On retry, recover the existing validated event or continue a pending write. Check for a commit already present after an ambiguous remote acknowledgement. Preserve the original on conflict and report an unconfirmed write honestly in the chat.
4. Start the parity check from the committed request and process it independently of the chat response. Use the approved audit export or dedicated audit read access from E07-T01. Apply the matching and retry rules in the contract and append the linked outcome. Reuse the request after a replay or restart and reuse the outcome for an identical audit observation.
5. Provide a final store/0 export covering the committed turn and parity evidence objects and its development checkpoint. Hold the checkpoint and public key separately for verification.

## Acceptance criteria

- [ ] RULE-07-02. Two distinct supported turns in different threads create distinct evidence objects. Identical replay returns the original object and receipt.
- [ ] RULE-07-03. The live action's confirmable response points to exact object bytes in Forgejo. A simulated unavailable write produces visible failure status. A fresh clone verifies against the pinned checkpoint.
- [ ] RULE-07-05. Operational credentials stay with the backend. The approved synthetic projection is preserved byte for byte.
- [ ] RULE-07-06. One durable check request is committed per turn. The Forgejo receipt is returned while audit data is pending. A verified match, an exact-ID conflict and an unavailable or ambiguous audit result produce the expected linked statuses. Reprocessing the same audit observation adds zero duplicate outcomes.
- [ ] RULE-07-07. The committed evidence links the file label observation to the version used. Source label evidence remains distinct from optional audit resource label evidence.

## Verification

Run the captured live turn, an exact replay, a conflict and a write interruption. Use fixtures for delayed, conflicting and unavailable audit data. Check the result against a live audit event when a shared ID is available. Compare turn object IDs, commit receipts and request count, then verify a fresh clone. Record the branch, commit, measured latency, schema, checkpoint and role used.

## Notes

[E01-T08 publication pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T08-publish-pilot-export.md) · [E02-T03 replay cases](../../epic-02-vnra-capture-automation/tickets/E02-T03-test-replay-and-lineage.md)

## Result

Pending. Live write and replay checks have not run.
