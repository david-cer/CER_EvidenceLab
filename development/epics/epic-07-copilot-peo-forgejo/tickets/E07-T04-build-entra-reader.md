# E07-T04 · Build the Entra read-only timeline

## Summary

**Role** engineer. **Depends on** [E07-T02 fixtures](E07-T02-seal-turn-peos.md). **Target** A plain browser log and record detail. E07-T99 checks it against live writes from E07-T03.

## Tasks

1. Use tenant Entra sign-in with validated tokens and app roles. Derive own-record access from the principal's tenant and object ID and the protected owner mapping. Confirm licensing for group-based app assignment and scope the approved reviewer group's grant to the demo collection. Record existing assignment and Conditional Access settings.
2. Serve saved records through the backend. Check authorisation for the list and every detail URL before returning record contents. Use a backend read identity for the private evidence log. Prevent an unauthorised session from receiving record text, counts or cached content.
3. Show chronological rows with capture time, thread, prompt, reply, write status and Purview parity status. A detail view shows the evidence object ID, log revision, source provenance and approved parity fields. Open that view directly from Copilot's log link. Render recorded text as text.
4. Show **Source document label** in the detail view with the observed label or status, source version and observation time. Use the approved label name mapping.

## Acceptance criteria

- [ ] RULE-07-04. In the fixture test, the owner reads both threads, the authorised reviewer can read the collection, and a signed-in nonmember is denied list and direct access. Test invalid token cases. Record the group-assignment and fresh-token removal checks for E07-T99.
- [ ] RULE-07-05. The view shows the approved projection, its provenance and unavailable state in human-readable form. It remains readable at desktop and phone widths.
- [ ] RULE-07-06. A saved turn can show Purview pending. The linked outcome updates the status without changing the saved turn. The detail view lists the fields checked.
- [ ] RULE-07-07. The view distinguishes the observed file label, a successful empty result and an unverified label read.

## Verification

Use the three fixture identities and both threads. Verify that the log link, detail and list enforce the same scope. Resolve content references only after authorisation. Record app roles and fixture results, and the live sign-in settings to exercise in E07-T99.

## Notes

[E05-T01 test trust and custody](../../epic-05-protected-promotion-control/tickets/E05-T01-agree-policy-and-trust.md) · [E06-T02 review view](../../epic-06-platform-lifecycle-rollout/tickets/E06-T02-build-lifecycle-view.md)

## Result

Pending. Access and UI checks have not run.
