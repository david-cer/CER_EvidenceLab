# E07-T03 · Record supported Copilot turns in the evidence log

## Summary

**Role** engineer. **Depends on** [E07-T01](E07-T01-qualify-copilot-source.md), [E07-T02](E07-T02-seal-turn-peos.md), [E07-T08](E07-T08-host-demo-backend.md) and recorded live demo approval.

## Tasks

1. Configure the private CER-owned demo log and the backend write credential. Record the custodian, retention and latency target. For a Git-backed demo, use stable object filenames and byte-preserving settings.
2. Wire the qualified action to the writer. Bind the Graph label observation to the source version the action consumes and record the read as unverified if access or version checks fail. Seal the reply and its source evidence. Save the exact evidence object and its parity request in one revision. Confirm the write before returning the saved reply, object ID, log revision and authorised detail link. Keep the initiating request to the approved correlation fields.
3. Serialize writes for the small demo. On retry, recover the existing validated event or continue a pending write. Check for a saved revision after an ambiguous acknowledgement and preserve the original on conflict. If confirmation exceeds the agreed response budget, return pending status. Let the same authorised caller replay the action to recover the evidence link after durable confirmation. Once failure is known, report it as failed.
4. Start the parity check from the saved request and process it independently of the chat response. Use the approved audit export or dedicated audit read access from E07-T01. Apply the matching and retry rules in the contract and append the linked outcome. Reuse the request after a replay or restart and reuse the outcome for an identical audit observation.
5. Provide a final store/0 export covering the saved turn and parity evidence objects and its development checkpoint. Hold the checkpoint and public key separately for verification.

## Acceptance criteria

- [ ] RULE-07-02. Two distinct supported turns in different threads create distinct evidence objects. Identical replay returns the original object and receipt.
- [ ] RULE-07-03. The live action's receipt points to exact object bytes at the saved log revision. A simulated slow or failed write shows the correct status and omits a success link until confirmation. A fresh export at the pinned revision verifies against the checkpoint.
- [ ] RULE-07-05. Operational credentials stay with the backend. The approved synthetic projection is preserved byte for byte.
- [ ] RULE-07-06. One durable check request is saved per turn. The write receipt is returned while audit data is pending. A verified match, an exact-ID conflict and an unavailable or ambiguous audit result produce the expected linked statuses. Reprocessing the same audit observation adds zero duplicate outcomes.
- [ ] RULE-07-07. The saved evidence links the file label observation to the version used. Source label evidence remains distinct from optional audit resource label evidence.

## Verification

Run the captured live turn, an exact replay, a conflict and a write interruption. Use fixtures for delayed, conflicting and unavailable audit data. Check the result against a live audit event when a shared ID is available. Compare turn object IDs, revision receipts and request count, then verify a fresh export. Record the log revision, measured latency, schema, checkpoint and role used.

## Notes

[E01-T08 publication pattern](../../epic-01-daintree-agent-lifecycle/tickets/E01-T08-publish-pilot-export.md) · [E02-T03 replay cases](../../epic-02-vnra-capture-automation/tickets/E02-T03-test-replay-and-lineage.md)

## Result

Pending. Live write and replay checks have not run.
