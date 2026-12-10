# Flutter CI Evidence

## Verified main run — #20

- [GitHub Actions run #20](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48667809830)
- Branch: `main`
- Commit: `17faa086835b0e5a314928321976569a06cddbcf`
- Trigger: `push`
- Status: **Success**

| Job | Result |
| --- | --- |
| Lint (format + analyze) | Passed |
| Test (coverage) | Passed 32 tests with **89.1% line coverage (254 of 285 lines)** |
| Build (debug APK) | Passed |

All steps in the Lint, Test, and Build jobs completed successfully. The coverage check passed the configured 70% minimum.

## Pull request verification — run #19

[GitHub Actions run #19](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48665777740) ran on the `pull_request` event for [PR #24](https://github.com/OmarTibi/Softwear-Engneering/pull/24). Lint, tests and coverage, and the debug APK build all passed. Line coverage was **89.1% (254 of 285 lines)**.

## Initial screenshot evidence — run #2

- [GitHub Actions run #2](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48564926172)
- Branch: `main`
- Commit: `678a89af77725162004b297c2922c5664a404ca6`
- Trigger: `push`
- Status: **Success**

The screenshot below records the three successful jobs from the initial green run. Run #20 above verifies the merge of PR #24 on main.

![GitHub Actions summary showing the three successful jobs in Flutter CI run #2](flutter-ci-run-2.png)
