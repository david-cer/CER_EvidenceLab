# Epic 07 · PoC B · Copilot evidence log

This demo shows a person chatting in Copilot, with each supported turn saved as a verifiable evidence object in a CER-owned versioned evidence log. An authorised reviewer can later check what was asked, what the agent returned and which document it used, all from one log across chat threads.

**Status** Draft. Source review complete. Tenant capability and live capture remain to be checked.

One custom Copilot Studio agent in Teams or Microsoft 365 returns a fixed demo reply to a scripted signed-consent question about an approved synthetic pack. Copilot shows **Open evidence log** when the write is confirmed. The existing Forgejo setup is available for the demo. [Copilot spec](../../../spec/Copilot.md)

## Demo

1. As the same Entra user, ask two supported questions in each of two fresh Copilot threads. Use the same question in both threads once to show that distinct turns have distinct records.
2. After each reply, open the evidence log. The timeline gains one row per supported turn. Open the labelled document's turn and show the source version, sensitivity label and Graph observation time alongside the evidence object ID and log revision. [Source label finding](findings/03-source-sensitivity-labels.md)
3. Sign in as a member of the authorised Entra reviewer group and open the demo log without either chat thread. Try the same direct link as another signed-in user outside that group and confirm access is denied. The owner can see their own turns across both threads.
4. Show a saved turn with **Purview pending**, then show the outcome from the approved audit result. For a matched result, point to the shared Microsoft message ID and the fields checked. Use a labelled fixture to show mismatch and unavailable results.
5. Replay one action and confirm the same evidence object, revision and turn count. Try an unscripted prompt and confirm the log gains no turn. Exercise a slow or failed write and check the status and link. Retrieve a fresh export at the pinned revision and verify the portable evidence objects against the separately recorded checkpoint and public key.

**Working route** A Copilot Studio action calls the approved Entra-protected HTTPS test backend. The backend seals approved prompt and reply references with their hashes and saves the evidence object and durable Purview check request in one log revision. Copilot sends the saved reply after the write is confirmed. The Entra read view shows write and audit status. [Hosting and data boundary](findings/04-host-identity-and-data-boundary.md)

**Scope** One test tenant, a private CER-owned versioned evidence log, one supported conversation flow, one approved synthetic pack with one labelled source document, a basic read-only timeline and record detail. Ordinary Copilot-wide capture, assessor review and amendments, Pneuma recall and production deployment are follow-up scope. The demo measures the reply returned by the action and checks it against the displayed reply during rehearsal.

## Reuse from prior tickets

| Earlier ticket | What Epic 07 reuses |
|---|---|
| [E01-T01](../epic-01-daintree-agent-lifecycle/tickets/E01-T01-capture-vnra.md) | Existing CLI hash and seal path and fixture verification. |
| [E01-T08](../epic-01-daintree-agent-lifecycle/tickets/E01-T08-publish-pilot-export.md) and [E01-T99](../epic-01-daintree-agent-lifecycle/tickets/E01-T99-finalise.md) | Keep exact export bytes, pin the revision and hand off the checkpoint for an independent review. The verified [Claude round trip](../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md) supplies the demonstrated baseline. |
| [E02-T01](../epic-02-vnra-capture-automation/tickets/E02-T01-define-capture-contract.md) and [E02-T03](../epic-02-vnra-capture-automation/tickets/E02-T03-test-replay-and-lineage.md) | Draft identity, exact-byte hashing, retry, conflict and incomplete-capture patterns. |
| [E05-T01](../epic-05-protected-promotion-control/tickets/E05-T01-agree-policy-and-trust.md) | Custody and test-trust questions to record at handoff. |
| [E06-T02](../epic-06-platform-lifecycle-rollout/tickets/E06-T02-build-lifecycle-view.md) | Read-only review with traceable IDs and a verified export. |

## Plan

[Contract](epic-07.contract.yaml) · [Hence SPL](epic-07-copilot-peo-forgejo.spl) · [Claim register](claim-register.yaml) · [Findings](findings/SYNTHESIS.md)

| Ticket | Entry | Outcome |
|---|---|---|
| [E07-T01 · Qualify the Copilot capture route](tickets/E07-T01-qualify-copilot-source.md) | Start here with the tenant owner | Proven action identity, prompt and reply checks, and measured latency. Audit correlation and source label checks are recorded. |
| [E07-T02 · Seal one evidence object per turn](tickets/E07-T02-seal-turn-peos.md) | Synthetic fixtures | Versioned capture mapping and verified objects. |
| [E07-T08 · Host the test backend](tickets/E07-T08-host-demo-backend.md) | Local preparation and an approved test route | Reachable HTTPS action, private log path and recorded hosting controls. |
| [E07-T03 · Record turns in the evidence log](tickets/E07-T03-write-turns-to-forgejo.md) | T01, T02, T08 and live demo approval | Confirmed live write, safe replay and a linked Purview parity outcome. |
| [E07-T04 · Build the Entra read view](tickets/E07-T04-build-entra-reader.md) | T02 fixtures | Authorised cross-thread timeline and record detail ready for live verification. |
| [E07-T99 · Run and verify the demo](tickets/E07-T99-finalise.md) | T03 and T04 | Reproducible demo and independent verification. |

## Stretch

- [E07-T05 · Add log filters](tickets/E07-T05-add-log-filters.md) by thread, date and capture source.
- [E07-T06 · Record a live Claude turn](tickets/E07-T06-add-claude-source.md) using the same evidence object profile with Claude provenance and Entra access.
- [E07-T07 · Trial human and agent DID bindings](tickets/E07-T07-verify-did-bindings.md) with verified bindings, scoped authorisation and a revocation check.
