# EvidenceLab PoC B · Evidence log for a custom Copilot agent

## First demo

A person chats with a custom Copilot Studio agent. Each supported turn leaves a verifiable evidence object in a CER-owned versioned evidence log. An authorised reviewer can use one log across chat threads to check what was asked, what the agent returned, and which source document and sensitivity labels were recorded.

Use a scripted signed-consent question and an approved synthetic test pack with a labelled SharePoint document. The backend returns a fixed, versioned demo reply. Check the displayed reply against the saved reply in the actual Copilot channel. Save approved prompt and reply references and their hashes so a reviewer can resolve the exact versions through the authorised view.

- **Capture and access** A test HTTPS backend validates the Entra user and calling app. The owner and approved Entra reviewer group can open the log. Access is denied to other signed-in users.
- **Write confirmation** Copilot shows **Open evidence log** after the saved revision is confirmed. A pending or failed write shows its status. Replaying the same turn retrieves the saved receipt when the write is confirmed.
- **Sensitivity labels in the log item** Seal the Microsoft Graph label observation inside the turn’s evidence object, bound to the exact SharePoint document version used. Record each assigned label’s ID, tenant and assignment method, plus the observation time. The authorised view shows the recorded labels with the source version and observation time, and distinguishes an empty result from an unverified read.
- **Audit parity** Start a Purview check with each write. Once audit data is available, join on the shared Microsoft message ID, compare the agreed fields and append the outcome. If the message cannot be matched unambiguously, record the unverified outcome. The evidence log shows write and audit status separately.
- **Independent verification** A reviewer retrieves a fresh export at a pinned revision, verifies it against a separately held signed checkpoint and public key, and checks the source document’s label observation in the exported turn object.

Epic 07 owns the tenant and hosting checks, demo data boundary and acceptance tests. [Epic 07 implementation plan](../development/epics/epic-07-copilot-peo-forgejo/README.md)

## Assessment and human review follow-up

Build on the capture path so a custom agent can return a draft finding and a link to the evidence behind it. A second person can open the link, check the exact source passage and record a review. This follows the approach in *Experiment Durable Evidence & Assessment Context*. Keep assessment services separate and preserve the evidence, proposed finding and human review in EvidenceLab.

### Demo scope

Use one VNRA-style documentary check, one approved synthetic test pack and one reviewer. For example, ask “Does this test pack include a signed consent form?” The agent reports what the pack shows within the assessor-support boundary described in *ARG — Solution Architecture — AI — VNRA Prototype*.

- The user sees a draft finding, evidence gaps and an **Open evidence log** link.
- The reviewer sees the exact passage, source version and location, and the draft. They can accept, amend or reject it.

### How it works

1. The custom agent calls one assessment tool with a question or criterion ID and an approved test-pack ID. The tool uses sources from that pack.
2. The backend retrieves passages and records what it actually supplied to the model. Preserve which passages were retrieved, supplied or cited. If the upstream service exposes citations alone, record them as citations.
3. Validate and save the draft. Each cited evidence ID must resolve to a passage supplied for the run. Record missing or conflicting evidence explicitly.
4. The agent displays the saved draft and link after the write is confirmed. The authenticated reviewer checks whether the passages support the draft and appends a timestamped decision. An amendment preserves the original draft.

### Minimum records

| Record | Proposed fields |
|---|---|
| Run | Run ID, question or criterion version, pack ID, timestamp, agent and model/configuration versions, draft output and status. |
| Evidence | Evidence ID, source document ID and version, page or section, retrieval time, exact excerpt or protected reference, and whether it was retrieved, supplied or cited. |
| Finding | Draft text, linked evidence IDs and status of evidence found, insufficient evidence or conflicting evidence. |
| Review | Finding ID, authenticated reviewer, timestamp, decision of accepted, amended or rejected, and a note. |

**Proposed interface** `POST /assessment-runs` returns the saved draft, run ID and evidence link. An authenticated view checks access when it opens the record. A separate review action appends the reviewer’s decision. The tool connection uses the Copilot channel and end-user access qualified in Epic 07. [Copilot Studio REST tools](https://learn.microsoft.com/en-us/microsoft-copilot-studio/agent-extend-action-rest-api)

### Acceptance checks

- **Evidence present** A reviewer opens the link and locates the exact passage in the recorded source version.
- **Evidence missing or conflicting** The agent shows the gap or conflict. The backend rejects a made-up citation ID.
- **Human review** A reviewer amends a draft and both versions remain visible.
- **Access or logging failure** An unauthorised caller receives no evidence. The chat shows a success link only for a confirmed write.

Start the follow-up in the development harness by mapping the four records to existing EvidenceLab interfaces and exercising the approved pack through question, draft, saved evidence and review. Connect the qualified Copilot front end once that works. Ordinary Microsoft 365 Copilot chat capture, bulk Purview ingestion, CRM write-back and production deployment are separate scopes.
