# US-04 | Password recovery verification

[Issue #6](https://github.com/OmarTibi/Softwear-Engneering/issues/6) · [Acceptance criteria](product-backlog.md#us-04--reset-password) · [Local setup](../README.md#password-reset-request-us-04)

US-04 was temporarily deferred from Sprint 1 and remained in the backlog
during Sprint 2. Implementation followed Sprint 2 closeout.

## Integration evidence

[PR #37](https://github.com/OmarTibi/Softwear-Engneering/pull/37) closed issue #6 as completed after Sprint 2.
The [branch run](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50847178371) and
[PR run](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50847288723) passed.
[Run #63](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50848682212) passed lint, tests with coverage
and the Android debug build on main at `6fc6e7a`. The local figures below
include US-04 and are separate from the Sprint 2 results.

## Acceptance result

The published criterion requires confirmation after an accepted request.
The tester requested instructions for a registered email from the sign-in
screen. Supabase returned HTTP 200 and Bookin displayed a neutral confirmation.
The tester also confirmed receipt of the email. This satisfies the request criterion.

## Additional recovery checks

The local Flutter suite passed 47 tests with 91.91% line coverage (591/643).
Formatting passed for 30 files. Analysis completed with 19 informational findings.

| Check | Evidence | Result |
| --- | --- | --- |
| Invalid input, retry, neutral confirmation and signed-out state | [Widget tests](../test/auth_flow_test.dart) with a fake repository | Passed |
| Password rules, matching fields, retry and sign-out callback | [Widget test](../test/new_password_test.dart) with simulated callbacks | Passed |
| Recovery screen, URL cleanup and retry navigation | Local web test with simulated Supabase responses | Passed |
| Rejected links and sending limits | Live Supabase logs showed HTTP 403 for invalid or expired links and HTTP 429 for the email limit. A simulated 429 verified the updated message. | Live retry blocked |
| Save a new password and sign in with it | Real account | Pending live verification |

## Remaining live check

Once sending is available, request one fresh link from the configured local
origin. Open the newest message once in the same browser profile. Choose a new
password, confirm the update, sign out and sign back in with the new password.
Record the outcome without including credentials, recovery URLs or tokens.
