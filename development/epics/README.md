# EvidenceLab development epics

Epics 01–06 cover the Daintree lifecycle, starting with a VNRA Test promotion. Epic 07 starts PoC B with turn evidence from a custom Copilot agent. Both use EvidenceLab to seal and verify evidence and Forgejo to retain it for review.

| Epic | Entry | Exit check |
|---|---|---|
| [01 · VNRA promotion evidence pilot](epic-01-daintree-agent-lifecycle/README.md) | Start with synthetic report fixtures and qualify a Test run in parallel. | A reviewer verifies a fresh Forgejo clone against an independently recorded checkpoint and traces the passing source evaluation digest to the observed Foundry deployment digest. |
| [02 · VNRA capture contract and automation](epic-02-vnra-capture-automation/README.md) | Accept E01-T99 | Replay produces no duplicate events, a partial run remains visibly incomplete, and a sealed digest mismatch verifies cryptographically while failing lineage. |
| [03 · Artifact catalogue evidence](epic-03-artifact-catalogue-evidence/README.md) | Accept E02-T99 | A reviewer can navigate from a Foundry deployment to an exact skill package release and its publication evidence, then back to the captured deployments that consumed it. |
| [04 · Operational lifecycle evidence](epic-04-operational-lifecycle/README.md) | Accept E03-T99 | A test rollback identifies the release restored, what Foundry observed and which passing evaluation still applies. |
| [05 · Protected promotion control](epic-05-protected-promotion-control/README.md) | Accept E04-T99 | Pass, mismatch, unavailable evidence and authorised exception behave as agreed. A reviewer reconstructs each decision from the policy version and evidence. |
| [06 · Shared platform lifecycle capability](epic-06-platform-lifecycle-rollout/README.md) | Accept E05-T99 | A second team onboards through the shared workflow. A reviewer traces a deployment from the lifecycle view and sealed export with no access to the original runner or chat. |
| [07 · PoC B · Copilot turn evidence in Forgejo](epic-07-copilot-peo-forgejo/README.md) | Qualify one custom Copilot action and map synthetic turns using the proven Forgejo round trip. | Four live turns across two threads produce four verified turn evidence objects with Purview parity status. The Entra owner and approved reviewer group can open the log. Access is denied to an unrelated signed-in user. |

All epics are drafts. The engineer verified the offline adapter with synthetic report fixtures in [E01-T01](epic-01-daintree-agent-lifecycle/tickets/E01-T01-capture-vnra.md). Workflow run qualification remains in [E01-T07](epic-01-daintree-agent-lifecycle/tickets/E01-T07-qualify-vnra-run.md).

Each epic has a contract, a Hence SPL plan, a claim register, findings and individual tickets. Finalisation is `ENN-T99`. Follow the [initiation guide](../INITIATION.md) for validation and handoffs.
