# E07-T07 · Trial human and agent DID bindings

## Summary

**Role** reviewer with the Entra app owner. **Stretch.** Reuse the authorisation checks from [E07-T04](E07-T04-build-entra-reader.md).

## Tasks

1. Check tenant support for Entra Verified ID for a human and Entra Agent ID with an approved DID binding for a workload. Compare the proposed binding with Pneuma's service-minted internal DID and record any profile changes an interoperability claim would need.
2. Define trusted issuers, binding proof and signature validation, audience and expiry, delegated scopes or app roles, revocation and key custody. Check how the service associates the credential with the same authenticated Entra subject and how it refuses a revoked binding.
3. Trial one human and one agent binding and record the verifiable evidence field and policy used.

## Acceptance criteria

One verified human and one verified agent binding can be independently traced to their Entra identities and allowed scopes. A claimed identifier, forged proof, wrong audience, wrong scope or revoked binding gives no access.

## Verification

Record actual tenant capabilities, issuer/key checks and positive and negative authorisation outcomes. Leave unavailable bindings open with the blocked capability identified.

## Notes

[Pneuma identity review](../findings/01-source-spec-review.md) · [AGT Entra integration review](../findings/02-microsoft-integration.md) · [Microsoft Entra Verified ID](https://learn.microsoft.com/en-us/entra/verified-id/decentralized-identifier-overview)

## Result

Stretch pending selection. Verification has not run.
