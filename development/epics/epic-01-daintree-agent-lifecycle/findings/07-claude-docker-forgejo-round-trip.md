# Finding 07 · Live Claude evaluation and Forgejo round trip

- **Kind** GitHub Actions run, Docker runtime observation and verified Forgejo clone.
- **Checked** 7 December 2026, Sydney, on the EvidenceLab Windows workstation at checkout revision `9c4c5878018d7c6b3cfa529d1b8f39b49b6276e5`.
- **Bears on** Portability of the capture and review path, and the draft field mapping for E02-T01. VNRA qualification remains in [E01-T07](../tickets/E01-T07-qualify-vnra-run.md).

## What was checked

GitHub Actions built the pilot image from the pinned `CER_CENTR` commit and sent three invented applications to Claude Sonnet 4.6. The evaluator checked the model's missing-field answers against the expected answers and all three passed. The workflow inspected the evaluated container and the separate Test container. Both reported the candidate image ID, and the Test container passed readiness. The recorded environment was `actions-local-docker-test`. [Pinned workflow](https://github.com/Berigny/CER_CENTR/blob/3ae93a766cd1bef47fe8fe20efe53ac6171227dc/.github/workflows/claude-evidence-pilot.yml)

The workflow sealed two linked evidence/0 assertions for evaluation and runtime in a development store. The Forgejo round trip preserved all seven artifact files byte for byte. The CLI and served WebAssembly verifier accepted a fresh Forgejo clone with six entries and zero findings. Exact file hashes for the evaluation, runtime observation and schema agreed with the sealed objects. The runtime object referenced the evaluation object. [Store verification rules](../../../../spec/store-0.md)

## Source and export pins

| Item | Value |
|---|---|
| Successful run and attempt | [47801499850, attempt 1](https://github.com/Berigny/CER_CENTR/actions/runs/47801499850) |
| Workflow head and source build commit | `3ae93a766cd1bef47fe8fe20efe53ac6171227dc` |
| Actions artifact | [`claude-evidence-pilot`, ID 16049869998](https://github.com/Berigny/CER_CENTR/actions/runs/47801499850/artifacts/16049869998). GitHub lists archive digest `sha256:d2bbc73f41a12c6ec046d02a9fc90dbb47732e80ebfa623da46c3b744adca1d6`. |
| Evaluated and deployed Docker image ID | `sha256:df4cee13bf784243a4b52e943d0804da7494d9d5569118ec2dd8a605ac80c137` |
| Runtime observation | `runtime.json`, `2026-12-07T10:36:17.226Z`, `ready: true` |
| Artifact members and exact hashes | `evaluation.json` `sha256:975d932d863bdfaca585283dbed4620af182def6dfefe61ca567aedce4dbdf8b`, `runtime.json` `sha256:12df7c82016c2bb83b58e6ec86aa24fc65ad220a7af04c4ff8b631dab32a47fa`, `capture-schema.json` `sha256:3b1ca3f05247ac4aa9579ad26794bc0c33887d21a3eb966bcbb5fb2619c47922` |
| Evidence IDs | Evaluation `sha256:a60e9cc0a021fdea93f4b23b7ee21923ce2f31eb9ffe6dcd056b539f82dadf3b`, runtime `sha256:9a56feb4fa72b5cbf035211081da79e90e80d2e5cf1005af33d215819f5345c5` |
| Forgejo commit and export path | `bc47c057daa05fc2316136291f5afe414d442915`, `claude-pilot/export/`. [Local private repository](http://localhost:3000/forgejo-admin/vnra-evidence/src/commit/bc47c057daa05fc2316136291f5afe414d442915/claude-pilot) |

## Earlier runs

| Run and attempt | What the capture recorded | Actions artifact expiry (UTC) |
|---|---|---|
| [47800361974, attempt 1](https://github.com/Berigny/CER_CENTR/actions/runs/47800361974) | Claude returned an output the evaluator could not score. Finding `invalid_output_shape`, no Test container, lineage `incomplete`. [Artifact 16051381913](https://github.com/Berigny/CER_CENTR/actions/runs/47800361974/artifacts/16051381913) | 14 December 2026, 10:29:31 |
| [47800856049, attempt 1](https://github.com/Berigny/CER_CENTR/actions/runs/47800856049) | All three cases passed and Docker image IDs matched. The readiness probe received a connection reset and recorded `ready: false`. Lineage `incomplete`. [Artifact 16051790619](https://github.com/Berigny/CER_CENTR/actions/runs/47800856049/artifacts/16051790619) | 14 December 2026, 10:32:26 |
| [47801499850, attempt 1](https://github.com/Berigny/CER_CENTR/actions/runs/47801499850) | Structured JSON evaluation passed, the readiness probe retried transient errors, and lineage was `match`. [Artifact 16049869998](https://github.com/Berigny/CER_CENTR/actions/runs/47801499850/artifacts/16049869998) | 14 December 2026, 10:36:17 |

All three exports passed EvidenceLab integrity verification. The successful artifact is retained at the pinned Forgejo commit. The other two were downloaded to the pilot workstation and remain useful as regression inputs while retained. A longer retention period and custodian for these examples are open decisions. [Draft capture mapping](../../epic-02-vnra-capture-automation/findings/03-pilot-field-comparison.md)

## Independent reviewer handoff

Give the reviewer the checkpoint ID and store public key below through a channel separate from the Forgejo clone. These are public verification values for a development store. The current Forgejo instance is bound to the pilot workstation's loopback address. Arrange reviewer access to the private repository for the fresh clone. [Local Forgejo guide](../../../../tools/forgejo/README.md)

| Verification value | Expected |
|---|---|
| Covering checkpoint | `sha256:3851514f0406c11b05f3bc59d3abf444a9799b12dc01937719e4b2c34c858d52` |
| Store public key | `ed25519:3JBpnP8kR4lcLFQHr4qTbQLwJZcIQiHeZj8Dv1CZ6U8` |

1. Clone branch `codex/claude-evidence-demo` into a new `claude-review` directory and check out commit `bc47c057daa05fc2316136291f5afe414d442915` by ID.
2. Select `claude-pilot/export/` in the browser verifier or run `evidence store verify claude-review/claude-pilot/export`. Confirm six entries, zero findings and the separately supplied checkpoint. Read `object.content.inline.key` from the verified genesis entry and compare it with the supplied public key. For a negative check, select only `manifest.json` and confirm `S_SEGMENT_HASH`. [Verifier instructions](../../../../tools/verify-page/README.md)
3. Find the evaluation and runtime objects by their IDs. Rehash `evaluation.json`, `runtime.json` and `capture-schema.json` with `evidence file-hash`. Compare the hashes with the sealed assertions. Follow the runtime object's linked evaluation ID and compare `evaluated_image` with `test_image`. Confirm three passing cases, `ready: true` and the source run, attempt and commit.
4. Record the reviewer, review time, checked revision and verifier, checkpoint and key comparison, artifact hash checks, observed image ID and any findings.

**Review result** Pending a second reviewer. The capture team performed the checks above on the pilot workstation. The Docker observation came from the Actions runner. [VNRA finalisation criteria](../tickets/E01-T99-finalise.md)
