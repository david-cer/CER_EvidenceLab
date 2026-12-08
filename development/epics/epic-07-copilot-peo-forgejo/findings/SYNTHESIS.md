# Findings synthesis

| Finding | Status | Next check |
|---|---|---|
| [01 · Pneuma and EvidenceLab record envelope](01-source-spec-review.md) | Pinned source review | Seal the first synthetic turn using the EvidenceLab profile and verify provenance with the existing verifier. [E07-T02](../tickets/E07-T02-seal-turn-peos.md) |
| [02 · Microsoft integration route and Purview parity](02-microsoft-integration.md) | Documented capabilities checked | Exercise the action in the approved channel. Prove turn identity and saved-reply rendering, then test the shared message IDs against Purview Audit. [E07-T01](../tickets/E07-T01-qualify-copilot-source.md) |
| [03 · Source file sensitivity label](03-source-sensitivity-labels.md) | Graph and Purview sources reviewed | Verify one approved SharePoint file's label and bind the observation to the version used by the action. [E07-T01](../tickets/E07-T01-qualify-copilot-source.md) |
| [04 · Host, identity and data boundary](04-host-identity-and-data-boundary.md) | Review considerations checked | Verify the test HTTPS host, fixed reply, token audience and client, and approved retention and data scope before live capture. [E07-T08](../tickets/E07-T08-host-demo-backend.md) · [E07-T01](../tickets/E07-T01-qualify-copilot-source.md) |

The observed [Claude evidence round trip](../../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md) supplies the verification baseline. The [draft capture mapping](../../epic-02-vnra-capture-automation/findings/03-pilot-field-comparison.md) supplies replay and provenance cases. The Epic 07 contract records the PoC's own acceptance checks.
