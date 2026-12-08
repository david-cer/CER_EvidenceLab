# E07-T04 · Build the Entra read-only timeline

## Summary

**Role** engineer. **Depends on** [E07-T03](E07-T03-write-turns-to-forgejo.md). **Target** A plain browser log and record detail for the synthetic demo.

## Tasks

1. Use tenant Entra sign-in with validated tokens and app roles. Derive own-record access from the principal's tenant and object ID and the protected owner mapping. Assign the demo reviewer role to the approved Entra group. Keep the group grant within the approved demo collection.
2. Serve saved records through the backend. Check authorisation for the list and every detail URL before returning record contents. Use a backend read identity for the private evidence log. Prevent an unauthorised session from receiving record text, counts or cached content.
3. Show chronological rows with capture time, thread, prompt, reply, write status and Purview parity status. A detail view shows the evidence object ID, log revision, source provenance and approved parity fields. Open that view directly from Copilot's log link. Render recorded text as text.
4. Show **Source document label** in the detail view with the observed label or status, source version and observation time. Use the approved label name mapping.

## Acceptance criteria

- [ ] RULE-07-04. The owner reads their turns from both threads. The approved group member can open the records without the chat. A signed-in nonmember cannot read the list or direct record link. Expired, wrong-tenant or wrong-audience tokens are denied.
- [ ] RULE-07-05. The view shows the approved projection, its provenance and unavailable state in human-readable form. It remains readable at desktop and phone widths.
- [ ] RULE-07-06. A saved turn can show Purview pending. The linked outcome updates the status without changing the saved turn. The detail view lists the fields checked.
- [ ] RULE-07-07. The view distinguishes the observed file label, a successful empty result and an unverified label read.

## Verification

Use three test identities and both threads. Verify that an authorised user's log link, detail and list give the same scope, and that the denied user receives no record data. Record the app roles and test results.

## Notes

[E05-T01 test trust and custody](../../epic-05-protected-promotion-control/tickets/E05-T01-agree-policy-and-trust.md) · [E06-T02 review view](../../epic-06-platform-lifecycle-rollout/tickets/E06-T02-build-lifecycle-view.md)

## Result

Pending. Access and UI checks have not run.
