EvidenceLab PoC B: Evidence log for a custom Copilot agent

The first PoC B demo records one evidence object per supported turn in a CER-owned versioned evidence log and starts a Purview audit parity check with each write. Epic 07 records the demo and its acceptance checks. The proposal below covers the assessment and human review follow-up. [PoC B implementation plan](../development/epics/epic-07-copilot-peo-forgejo/README.md)

Build one custom agent that returns a draft finding and a link to the evidence behind it. The test is whether a second person can open that link, check the exact source passage, and record a review without needing the original chat or asking the developer what happened.

This follows the approach in Experiment Durable Evidence & Assessment Context: keep assessment services separate and preserve the evidence, proposed finding and human review in EvidenceLab. Your Teams update describes a Daintree proof of concept that writes discrete evidence objects to a versioned repository. That’s the first integration point I’d check, but I haven’t verified the repository code or interfaces.

1. Demo scope

Use one VNRA-style documentary check, one approved test pack, and one reviewer. For example:“Does this test pack include a signed consent form?” Use an approved non-sensitive pack, not a live application. The agent reports what the pack shows, not whether the application meets a legal requirement. That keeps the PoC within the assessor-support boundary described in ARG - Solution Architecture - AI - VNRA Prototype.

What the user sees: a draft finding, any evidence gaps, and an Open evidence log link.
 What the reviewer sees: the exact passage, source version and location, what the agent proposed, and a way to accept, amend or reject it.

2. How it works
The custom agent calls one assessment tool with a question or criterion ID and an approved test-pack ID. It doesn’t answer this check from general knowledge or search outside the pack.
The backend retrieves passages and records what was actually sent to the model. Keep three things distinct: passages retrieved, passages supplied to the model, and passages cited for a finding. If an upstream service only exposes citations, label them as such rather than claiming to know its full retrieval context.
The backend validates and saves the draft. Every cited evidence ID must resolve to a passage supplied for that run. That check proves the reference is traceable, not that the passage supports the finding. If evidence is missing or contradictory, say so. If the log can’t be saved, don’t present the finding as logged.
The agent displays the saved finding and link without rewriting it. The reviewer adds a separate, timestamped review record. An amendment never overwrites the original AI draft.
3. Minimum build
Component	Proposed PoC contractRun	Run ID, question or criterion version, test-pack ID, timestamp, agent and model/configuration versions, draft output and status.
Evidence	Evidence ID, source document ID and version, page or section, retrieval time, and exact excerpt or a protected reference to it. Record whether it was retrieved, supplied or cited.
Finding	Finding text, linked evidence IDs, and a draft status: evidence found, insufficient evidence, or conflicting evidence.
Review	Finding ID, authenticated reviewer, timestamp, accepted / amended / rejected, and a note. Append the review; preserve the draft.

Proposed interface: POST /assessment-runs returns the saved draft, run ID and log link. An authenticated read view shows the record, and a separate review action appends the reviewer’s outcome. These are proposed interfaces, not confirmed repo endpoints. Restrict the test pack and evidence view to the approved demo group, and check authorisation when the log is opened, not just when the link is issued.

Copilot front end: If the CER environment permits it, use a custom Copilot Studio agent to call the backend through an authenticated tool. Microsoft documents an OpenAPI-based REST tool route for the standard harness as preview, with maker and licensing prerequisites. Confirm that route before committing to it. If it’s blocked, prove the evidence flow in the existing dev harness and add the Copilot front end later.

4. What counts as a pass
Evidence present: A reviewer opens the log from the answer and locates the exact passage in the recorded source version without using the chat.
Evidence missing or conflicting: The agent shows the gap or conflict rather than asserting the check passed. A made-up citation ID is rejected.
Human review: The reviewer amends a draft; both the original and the amendment remain visible.
Access or logging failure: An unauthorised user can’t see the evidence, and a failed write doesn’t produce a success link.

First build task: Map those four record types to what CER_EvidenceLab/development already supports, then run one test pack through question → draft → saved log → human review before wiring up Copilot. Keep ordinary Microsoft 365 Copilot chat capture, bulk Purview ingestion, CRM write-back and production deployment out of this first slice.

The spec deliberately separates what the agent saw, what it claimed, and what a human verified. That’s what makes the demo more useful than a chat transcript with citations.
