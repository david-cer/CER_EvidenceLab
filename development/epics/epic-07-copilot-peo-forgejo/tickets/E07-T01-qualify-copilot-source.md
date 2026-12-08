# E07-T01 · Qualify the Copilot capture route

## Summary

**Role** reviewer with the Copilot Studio maker and tenant administrator. **Target** One approved test agent in the selected Teams or Microsoft 365 channel.

## Tasks

1. Confirm the maker, licence, channel, synthetic consent pack, active data policy and approved HTTPS route. Limit the agent to the approved topic, pack and backend route. Record applicable policy for connectors, unauthenticated chat and external knowledge sources. Record the actual connector, Entra registrations, consent and whether a first-use sign-in is shown. Use an approved end-user OAuth connection to the evidence API. If the backend calls Graph under the user's authority, qualify the separate downstream token.
2. Use an approved probe such as the one in E07-T08. Confirm which values describe the user, message, conversation, source time and input. Validate audience and approved calling client as well as identity and scope. Distinguish validated token claims from channel-supplied fields. Replay the same action and repeat the same question across threads to prove the per-message key.
3. Use one explicit topic action and one reply message. Bind the input to the approved scripted prompt and have the backend return the pinned synthetic reply. Compare the action input with the script and the returned reply with what the channel displays. Record missed calls, redelivery and any field or text differences. Measure the initial 10-second target and agree the write response budget for the actual route.
4. Pin the selected channel and action, field mapping, model or agent revision and the authorization setup in the ticket result. If live qualification is unavailable, record the blocker and continue rehearsing with labelled fixtures.
5. With the Purview audit owner, search for the test interaction and compare `AppIdentity`, `Messages[].ID` and the prompt or response marker with what the action can observe. Record the available shared IDs, compared fields, approved export or API access, and observed audit delay. Record an unverified correlation when an exact join is unavailable.
6. With the SharePoint, Purview and Entra owners, select a supported labelled synthetic file, confirm its label mapping and check the approved Graph identity and permission. Exercise `extractSensitivityLabels` against that file and record the item, version checks, returned fields and whether the selected file appears in Audit.
7. Record the active tenant and processing region, data movement setting, model if used, and the records owner's retention decision for the applicable transcript, chat, compliance and audit copies. Link the live demo approval only after the hosted route and data scope have been agreed.

## Acceptance criteria

- [ ] RULE-07-01. A supported turn reaches the authenticated endpoint with a stable turn ID and a distinct thread ID. A retry retains the identity and separate turns have different identities.
- [ ] RULE-07-04. The backend establishes the end user, verifies the evidence API audience and approved client, and denies an invalid principal, a Graph-audience token, an unapproved client or missing write scope.
- [ ] RULE-07-01 and RULE-07-05. The action receives the scripted prompt and the channel displays the saved reply in the checked representation. An unsupported prompt produces no EvidenceLab write.
- [ ] RULE-07-06. The Purview result records which fields, if any, support an exact join and how they were checked. Capture can proceed with an explicit unverified state when parity is unavailable.
- [ ] RULE-07-07. The preflight records how the label is sourced and how the file version is checked. Record the observed result or the specific dependency preventing live label verification.
- [ ] RULE-07-08. The route, tenant policy, data scope and observed timing are recorded for the hosting and writer tickets.

## Verification

Repeat in two threads and with a second authorised test user. Record observed field names, how identity and retries were checked, the approved channel and case outcomes. Use the same synthetic turns to check audit search availability and any shared identifiers. Record any tenant capability as unverified until it is exercised.

## Notes

[Microsoft route review](../findings/02-microsoft-integration.md) · [Source label authority](../findings/03-source-sensitivity-labels.md) · [Host and tenant checks](../findings/04-host-identity-and-data-boundary.md) · [Copilot spec](../../../../spec/Copilot.md)

## Result

Pending. Tenant capability and live checks have not run.
