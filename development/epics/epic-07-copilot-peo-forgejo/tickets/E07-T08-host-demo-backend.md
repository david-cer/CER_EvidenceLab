# E07-T08 · Host the PoC B test backend

## Summary

**Role** engineer with the tenant and hosting owners. **Target** An approved test runtime serving the authenticated Copilot action and Entra read view. Local preparation can proceed while the tenant route is being qualified.

## Tasks

1. Record the test runtime, HTTPS ingress, endpoint host and region, permitted callers and private path to the evidence log. Confirm the active Power Platform data policy allows the selected action and channel. Use an existing approved test environment where available.
2. Configure the test endpoint and its Entra audience and client restrictions. Keep the log and operational credentials behind the backend. Assign custody for the backend write credential, development signing key and owner pseudonym key. A managed identity and approved secret store can supply these where available.
3. Provide a minimal authenticated probe for E07-T01. Check that the selected Copilot channel reaches it and that the service can reach the private log using test credentials. Record the runtime, ingress, policy and reachability evidence for E07-T03.
4. Record the runtime and retention evidence agreed with the test data and records owners. Record how to disable the demo route and rotate the test credentials.

## Acceptance criteria

- [ ] RULE-07-08. The approved HTTPS test endpoint is reachable from the chosen channel. The evidence log is reachable by the backend on its private route and remains private.
- [ ] RULE-07-04. The API verifies the expected audience and approved client. An invalid, wrong-audience or unapproved-client token is denied. Document the backend and reviewer credential boundary.
- [ ] The region, policy, relevant retention arrangements, custodians and run instructions are recorded.

## Verification

Record the hosted probe, actual channel, access tests and private log reachability with synthetic data. Verify that normal service logs omit credentials and prompt text. E07-T01 can qualify the action against this probe or another already approved test endpoint.

## Notes

[Hosting and identity finding](../findings/04-host-identity-and-data-boundary.md) · [Existing local pilot setup](../../../../tools/forgejo/README.md)

## Result

Pending. Test hosting has not run.
