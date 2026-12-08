# Epic 07 · PoC B · Copilot turn evidence in Forgejo

This demo shows a person chatting in Copilot, with each supported turn saved as a verifiable evidence object in private Forgejo. An authorised reviewer can later see what was asked, what the agent returned and which document it used, all from one log across chat threads.

**Status** Draft. Source review complete. Tenant capability and live capture remain to be checked.

One custom Copilot Studio agent in Teams or Microsoft 365 answers a signed-consent question about an approved synthetic test pack with a labelled SharePoint document. Copilot shows **Open evidence log** when Forgejo confirms the write. [Copilot proposal](../../../spec/Copilot.md)

## Demo

1. As the same Entra user, ask two supported questions in each of two fresh Copilot threads. Use the same question in both threads once to show that distinct turns have distinct records.
2. After each reply, open the evidence log. The timeline gains one row per supported turn. Open the labelled document's turn and show the source version, sensitivity label and Graph observation time alongside the evidence object ID and commit. [Source label finding](findings/03-source-sensitivity-labels.md)
3. Sign in as a member of the authorised Entra reviewer group and open the demo log without either chat thread. Try the same direct link as another signed-in user outside that group and confirm access is denied. The owner can see their own turns across both threads.
4. Show a saved turn with **Purview pending**, then show the outcome from the approved audit result. For a matched result, point to the shared Microsoft message ID and the fields checked. Use a labelled fixture to show mismatch and unavailable results.
5. Replay one action in the test harness and confirm the same evidence object and commit come back with the same turn count. Exercise an unavailable writer and confirm Copilot reports the logging failure. Verify the portable evidence objects in a signed export from a fresh Forgejo clone against the separately recorded checkpoint and public key.

**Working route** A Copilot Studio action calls an Entra-protected EvidenceLab endpoint. The backend seals the reply and commits the evidence object and a durable Purview check request together. The agent sends the saved reply after Forgejo confirms the write. The check runs as audit data becomes available and appends an outcome linked to the original object. The Entra read view shows both statuses. E07-T01 qualifies the live action and checks which Microsoft identifiers are shared. [Integration finding](findings/02-microsoft-integration.md)

**Scope** One test tenant, dedicated private Forgejo repository, one supported conversation flow, one approved synthetic pack with one labelled source document, a basic read-only timeline and record detail. Ordinary Copilot-wide capture, assessor review and amendments, Pneuma recall and production deployment are follow-up scope. The demo measures the reply returned by the action and checks it against the displayed reply during rehearsal.

## Reuse from prior tickets

| Earlier ticket | What Epic 07 reuses |
|---|---|
| [E01-T01](../epic-01-daintree-agent-lifecycle/tickets/E01-T01-capture-vnra.md) | Existing CLI hash and seal path and fixture verification. |
| [E01-T08](../epic-01-daintree-agent-lifecycle/tickets/E01-T08-publish-pilot-export.md) and [E01-T99](../epic-01-daintree-agent-lifecycle/tickets/E01-T99-finalise.md) | Keep exact export bytes, pin the commit and hand off the checkpoint for a fresh-clone review. The verified [Claude round trip](../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md) supplies the demonstrated baseline. |
| [E02-T01](../epic-02-vnra-capture-automation/tickets/E02-T01-define-capture-contract.md) and [E02-T03](../epic-02-vnra-capture-automation/tickets/E02-T03-test-replay-and-lineage.md) | Draft identity, exact-byte hashing, retry, conflict and incomplete-capture patterns. |
| [E05-T01](../epic-05-protected-promotion-control/tickets/E05-T01-agree-policy-and-trust.md) | Custody and test-trust questions to record at handoff. |
| [E06-T02](../epic-06-platform-lifecycle-rollout/tickets/E06-T02-build-lifecycle-view.md) | Read-only review with traceable IDs and a verified export. |

These links identify specific outputs and design references. PoC B starts with the demonstrated EvidenceLab/Forgejo path and its own source and access checks.

## Plan

[Contract](epic-07.contract.yaml) · [Hence SPL](epic-07-copilot-peo-forgejo.spl) · [Claim register](claim-register.yaml) · [Findings](findings/SYNTHESIS.md)

| Ticket | Entry | Outcome |
|---|---|---|
| [E07-T01 · Qualify the Copilot capture route](tickets/E07-T01-qualify-copilot-source.md) | Start here with the tenant owner | Proven action identity and reply rendering, with audit correlation and source label checks recorded. |
| [E07-T02 · Seal one evidence object per turn](tickets/E07-T02-seal-turn-peos.md) | Synthetic fixtures | Versioned capture mapping and verified objects. |
| [E07-T03 · Record turns in Forgejo](tickets/E07-T03-write-turns-to-forgejo.md) | T01 and T02 | Confirmed live write, safe replay and a linked Purview parity outcome. |
| [E07-T04 · Build the Entra read view](tickets/E07-T04-build-entra-reader.md) | T03 | Authorised cross-thread timeline and record detail. |
| [E07-T99 · Run and verify the demo](tickets/E07-T99-finalise.md) | T04 | Reproducible demo and independent verification. |

## Stretch

- [E07-T05 · Add log filters](tickets/E07-T05-add-log-filters.md) by thread, date and capture source.
- [E07-T06 · Record a live Claude turn](tickets/E07-T06-add-claude-source.md) using the same evidence object profile with Claude provenance and Entra access.
- [E07-T07 · Trial human and agent DID bindings](tickets/E07-T07-verify-did-bindings.md) with verified bindings, scoped authorisation and a revocation check.
