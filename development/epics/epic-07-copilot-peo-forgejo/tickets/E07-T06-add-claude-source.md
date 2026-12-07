# E07-T06 · Record a live Claude chat turn

## Summary

**Role** engineer. **Stretch.** Reuse the committed turn profile and Entra read view from [E07-T03](E07-T03-write-turns-to-forgejo.md) and [E07-T04](E07-T04-build-entra-reader.md).

## Tasks

Choose an approved Claude-backed chat harness or an approved client hook that can observe the completed reply. Authenticate the human through the same Entra boundary. Record actual provider, client, agent and available model provenance and seal using the same evidence object profile.

## Acceptance criteria

A live Claude chat turn and the Copilot turns appear together for the authorised owner and reviewer. Provider and source claims are visible. Replay returns the same receipt and the denied identity still sees no protected records.

## Verification

Open the authorised view and verify a fresh clone with records from both sources. Record the exact source route and what the integration observed.

## Notes

The prior Claude Actions pilot demonstrated evaluation and deployment capture. This ticket proves an authorised chat turn. [Claude Forgejo baseline](../../epic-01-daintree-agent-lifecycle/findings/07-claude-docker-forgejo-round-trip.md)

## Result

Stretch pending selection. Verification has not run.
