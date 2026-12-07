# Finding 03 · Map Claude and VNRA to common capture fields

**Status** Draft for E02-T01. The Claude rows come from live synthetic reports and verified exports. The VNRA rows come from the inspected workflow and its source-shaped fixtures. A qualified VNRA run is still needed to check the mapping against real VNRA report bytes. [Claude round trip](../../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md) · [VNRA field bindings](../../epic-01-daintree-agent-lifecycle/findings/04-source-field-bindings.md)

## Proposed shared fields

| Field | Claude pilot | VNRA pilot |
|---|---|---|
| Workload identity and schema version | `claude-evidence-pilot` is the workload identity. The assertion pins `claude-evidence-pilot/stage@1` and the exact schema hash. Claude Sonnet 4.6 is a separate model field. | Use the stable VNRA workload identity with environment-specific agent names and exact version on the runtime observation. Keep each source report's schema version and the adapter's projection version. |
| Workflow and source build identity | The run URL supplies repository and run ID. The assertion carries the attempt and commit. The workflow built from that checkout, so the workflow head and source build commit coincide for this run. Pin the workflow path alongside them. | Keep Actions repository, workflow path, head SHA, run ID and attempt. Build identity comes from `source_commit_sha` and the expected digest supplied at dispatch. |
| Release artifact and observations | The candidate image ID comes from the local Docker image store. Separate calls to Docker record the evaluated container's and Test container's image IDs. | The dispatch expects an ACR manifest digest. Both available candidate suites, the target ACR report and the exact Foundry version read are distinct sources. |
| Evaluation role and result | Candidate missing-field evaluation with aggregate result, observed model and prompt hash. Baseline and comparison are outside this pilot's scope. | Candidate chat and full-assessment suites and the corresponding Test baseline suites and comparisons. Preserve role and availability. A baseline marked unavailable cannot satisfy a candidate pass. |
| Deployment and readiness | `actions-local-docker-test`, observed image ID and `ready`. The missing Test image in the first run means the deployment was not attempted. | Target environment, agent name, exact version and status. Keep the digest read from `definition.image` separate from both the ACR deployment artifact and optional Foundry metadata. |
| Provenance and timestamps | Run and attempt, artifact ID and member path, byte hash and schema hash, `evaluated_at` and Docker `observed_at`. The runtime assertion links to the evaluation assertion ID. | Separate source artifact IDs and paths or approved retained references, exact byte hashes and the time of the Foundry version read. Carry each observation's source independently. |

Record the digest kind alongside the value. The Docker image ID identifies the image configuration, while ACR's manifest digest identifies a registry manifest. Compare values of the same kind or require separately verified mapping evidence. If the expected comparison lacks that evidence, record the lineage as `incomplete`. [Epic 02 contract](../epic-02.contract.yaml)

## Event identity and replay

Propose a source event key over repository, workflow path, run ID, attempt, event type, role and a stable source member or observation identifier. Keep the upload's artifact ID as provenance. Retain exact artifact hashes and source observation times separately from capture and store receipt times. An existing event key with the same source hashes is a repeat. A conflicting observation for an existing key needs a finding or an explicit correction linked to the original. A different attempt has its own key. Evidence object IDs also depend on canonical content and time, so replay needs the source event key even when a recapture would generate a different object ID. [EvidenceLab writer and lineage checks](02-ingest-semantics.md)

Keep source classifications and permitted fields with the mapping. The Claude reports include invented case IDs and scores. For VNRA, keep the exact report bytes in approved storage and seal the permitted projection, exact byte hashes and controlled references. Track evaluation, runtime and capture status separately. [Epic 01 field and custody rules](../../epic-01-daintree-agent-lifecycle/epic-01.contract.yaml)

## Checked examples and remaining tests

| Case | Expected handling | Status |
|---|---|---|
| Claude run 47800361974 | Evaluation unscored, Test deployment unattempted, lineage `incomplete`. | Observed. Sealed export verifies. |
| Claude run 47800856049 | Evaluation passed and image IDs match. Failed readiness leaves lineage `incomplete`. | Observed. Sealed export verifies. |
| Claude run 47801499850 | Evaluation passed, the same image was observed in Test and readiness succeeded. | Observed. The fresh Forgejo clone verifies and lineage is `match`. |
| Repeat the same source event and member bytes | No new lifecycle event. | E02-T03 test pending. |
| Same event key, different source bytes | Preserve the original and surface a conflict or a linked correction. | E02-T03 test pending. |
| New attempt of the same run | Separate capture with its own source key. | E02-T03 test pending. The observed Claude retries used new runs. |
| Available candidate evaluation fails with complete, consistent release observations | Record `evaluation-failed` and preserve the source result. | E02-T03 test pending. |
| Complete evaluation with a differing observed deployment digest of the same kind | Seal the contradiction. Integrity verification passes and lineage is `mismatch`. | E02-T03 test pending. |

## Decisions to record in E02-T01

Agree which source members require durable originals, the approved storage location, retrieval access, retention period and custodian. Claude used seven-day Actions retention and a private local Forgejo copy of the successful bundle. VNRA sets 30-day artifact retention in Actions. Agree the stable observation identifier and correction format before adding capture to the VNRA workflow. [Artifact lifetime](01-artifact-lifetime.md) · [Replay and lineage ticket](../tickets/E02-T03-test-replay-and-lineage.md)
