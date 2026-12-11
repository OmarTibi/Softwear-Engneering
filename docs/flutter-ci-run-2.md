# Flutter CI Evidence

## Latest successful main run — #30

- [GitHub Actions run #30](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48676162637)
- Branch: main
- Commit: 51cdcdbe91270701a8ff329688905597ae802e6b
- Trigger: push
- Completed: 10 December 2026
- Status: **Success**

| Job / gate | Result |
| --- | --- |
| Lint (format + analyze) | Passed |
| Test (coverage) | **32 tests passed** |
| Line coverage gate | **89.1% (254 of 285 lines)** — passed the 70% minimum |
| Build (debug APK) | Passed |

Run #30 followed the merge of [PR #26](https://github.com/OmarTibi/Softwear-Engneering/pull/26). It is existing CI evidence and was not re-run during the Sprint 1 closeout.

The automated Flutter tests use an in-memory/fake authentication repository. They verify the client-side flows but are not a live Supabase integration test.

## Previous successful main run — #20

- [GitHub Actions run #20](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48667809830)
- Branch: main
- Commit: 17faa086835b0e5a314928321976569a06cddbcf
- Trigger: push
- Status: **Success**

Lint, test, and debug APK build passed. The run recorded 32 tests and 89.1% line coverage (254 of 285 lines).

## Pull request verification — run #19

[GitHub Actions run #19](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48665777740) ran on the pull_request event for [PR #24](https://github.com/OmarTibi/Softwear-Engneering/pull/24). Lint, tests and coverage, and the debug APK build all passed. Line coverage was 89.1% (254/285).

## Initial screenshot evidence — run #2

- [GitHub Actions run #2](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48564926172)
- Branch: main
- Commit: 678a89af77725162004b297c2922c5664a404ca6
- Trigger: push
- Status: **Success**

The screenshot below records the three successful jobs from the initial green run.

![GitHub Actions summary showing the three successful jobs in Flutter CI run #2](flutter-ci-run-2.png)
