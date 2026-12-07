# E07-T01 · Qualify the Copilot capture route

## Summary

**Role** reviewer with the Copilot Studio maker and tenant administrator. **Target** One approved test agent in the selected Teams or Microsoft 365 channel.

## Tasks

1. Confirm the maker, license, channel, synthetic consent pack, connector policy and approved HTTPS backend route. Confirm the tool uses an end-user OAuth connection to the EvidenceLab API. Record any first-use consent or sign-in prompt.
2. Run a bounded action or mock endpoint through the real channel. Confirm which values describe the user, message, conversation, source time and input. Inspect only the necessary redacted claims. Derive the human identity from the API token's validated tenant and object ID. For stable turn identity, replay the same action and exercise identical question text in two separate threads.
3. Have the topic render the action's returned reply directly. Compare the saved reply and rendered text for the scripted cases. Record missing fields, observed latency and what the transport can establish about the displayed reply.
4. Pin the selected channel and action, field mapping, model or agent revision and the authorization setup in the ticket result. If live qualification is unavailable, record the blocker and continue rehearsing with labelled fixtures.

## Acceptance criteria

- [ ] RULE-07-01. A supported turn reaches the authenticated endpoint with a stable turn ID and a distinct thread ID. A retry retains the identity and separate turns have different identities.
- [ ] RULE-07-04. The backend can establish the actual end user from its validated token and reject a request with an invalid principal or missing write scope.
- [ ] The agent can show the saved reply in the selected channel with normal chat UX. The confirmed route and test boundaries are documented.

## Verification

Repeat in two threads and with a second authorised test user. Record observed field names, how identity and retries were checked, the approved channel and case outcomes. Record any tenant capability as unverified until it is exercised.

## Notes

[Microsoft route review](../findings/02-microsoft-integration.md) · [Existing Copilot proposal](../../../../spec/Copilot.md)

## Result

Pending. Tenant capability and live checks have not run.
