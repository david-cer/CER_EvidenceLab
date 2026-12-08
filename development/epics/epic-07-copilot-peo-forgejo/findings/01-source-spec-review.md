# Finding 01 · Pneuma and EvidenceLab agree on the record envelope

**Checked** 8 December 2026, Sydney. Pneuma at `7da99aa15c57859246785294f5f32b70bf6aadee` and EvidenceLab at `5479765ca24030cf0df95164f1cb34e89d6d953b`.

| Source | What PoC B takes from it |
|---|---|
| [Pneuma design, sections 2, 5, 6 and 12](https://github.com/Berigny/pneuma/blob/7da99aa15c57859246785294f5f32b70bf6aadee/docs/design.md) | One portable evidence object is an `evidence/0` record. Capture writes the bytes available from a particular path and labels their provenance. A matching rendered reply can supply additional evidence. Session and turn identity matter. Pneuma's desktop vault, keys, grades, coordinates and recall are its own design. |
| [Pneuma auth, sections 1 and 5](https://github.com/Berigny/pneuma/blob/7da99aa15c57859246785294f5f32b70bf6aadee/docs/auth.md) | Hosted identity can bind Microsoft sign-in by tenant and object ID. The authenticated session establishes identity. Pneuma currently proposes service-minted internal DIDs and record-specific keys. PoC B uses a private synthetic collection with Entra checks at the application boundary. DID and record-key interoperability require their own validation. |
| [EvidenceLab Copilot proposal](../../../../spec/Copilot.md) | A custom agent can use one approved test pack and return an evidence link. Keep observed, supplied and cited material distinguishable. Confirm a write before displaying success. The first PoC B check is capture and read-back. The full draft-finding and append-only human-review workflow remains a later slice. |
| [EvidenceLab protocol](../../../../spec/evidence-0.md) and [Claude pilot](../../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md) | The CLI already seals evidence/0 objects, and a fresh checkout of the private pilot repository preserved a verified signed export. Reuse that path and define a small versioned Copilot payload. |

## Capture consequence

Capture the prompt the authenticated action actually receives and the reply the backend actually returns. Have the Copilot topic render that reply directly. The demo reviewer compares it against the rendered response. Treat host display capture, independent witnesses and Pneuma profile compatibility as separate evidence claims that would require their own implementation checks.
