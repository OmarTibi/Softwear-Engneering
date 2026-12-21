# Bookin — Project Board & Sprint 1 Closeout Report

**Closeout date:** 11 December 2026  
**Repository:** [OmarTibi/Softwear-Engneering](https://github.com/OmarTibi/Softwear-Engneering)  
**Project Board:** [Bookin Project Board](https://github.com/users/OmarTibi/projects/1)  
**Milestone:** [Sprint 1 — Foundation & Account Access](https://github.com/OmarTibi/Softwear-Engneering/milestone/1)

## Later updates

Sprint 2 closed issues #7–12. [US-04](us-04-recovery.md) closed separately after Sprint 2. The original figures below describe Sprint 1.

## 1. Board inventory

The board/report baseline contains 22 GitHub issues:

| Item | Count |
| --- | ---: |
| Product Backlog user stories | 20 |
| Technical enablers | 2 |
| Sprint 1 scope | 5 issues |
| Product stories retained in backlog | 17 |
| Sprint 1 commitment | 12 story points |

## 2. Sprint 1 issue state

| Issue | Work item | State after closeout |
| --- | --- | --- |
| [#1](https://github.com/OmarTibi/Softwear-Engneering/issues/1) | EN-01 — Project Setup & Configuration | Closed |
| [#2](https://github.com/OmarTibi/Softwear-Engneering/issues/2) | US-01 — Create a Bookin Account | Closed |
| [#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3) | US-02 — Sign In | Closed |
| [#4](https://github.com/OmarTibi/Softwear-Engneering/issues/4) | US-03 — Sign Out | Closed |
| [#5](https://github.com/OmarTibi/Softwear-Engneering/issues/5) | EN-02 — Initial GitHub Actions CI Workflow | Closed before this closeout |

The five selected items represent 12 story points. At Sprint 1 closeout, issues #6–#22 (US-04–US-20) remained open as the 17-story product backlog. No backlog story was closed or pulled into Sprint 1.

## 3. Repository and CI evidence

The following pull requests are merged into main:

- [PR #23 — Supabase connection](https://github.com/OmarTibi/Softwear-Engneering/pull/23)
- [PR #24 — Supabase migration](https://github.com/OmarTibi/Softwear-Engneering/pull/24)
- [PR #25 — Setup and CI documentation](https://github.com/OmarTibi/Softwear-Engneering/pull/25)
- [PR #26 — Align README analyzer command with CI](https://github.com/OmarTibi/Softwear-Engneering/pull/26)

Latest existing green workflow evidence:

- [Flutter CI Run #30](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48676162637)
- Commit: 51cdcdbe91270701a8ff329688905597ae802e6b
- Lint, tests, and debug APK build passed.
- 32 automated tests passed.
- Line coverage: 89.1% (254/285), above the 70% gate.

The Product Owner also confirmed that the Customer account flow was manually tested and worked. This closeout did not execute or repeat tests.

## 4. Documentation updated for closeout

- README.md — current Sprint 1 state and latest CI run.
- docs/sprint-1-plan.md — converted from a planning draft to a final implementation/closeout record.
- docs/flutter-ci-run-2.md — added Run #30 as the latest successful CI evidence.
- docs/project-board-report.md — this updated board inventory and closeout report.

## 5. Limitations that remain visible

The GitHub connection used for this update supports repository file updates and issue state changes, but does not expose GitHub Projects v2 field mutations or milestone state changes. Therefore:

1. Sprint 1 issues #1–#5 are closed in GitHub.
2. The Project Board custom Status field was not directly edited or independently confirmed as Done. Check the board and move the five cards to Done if automation did not do so.
3. Milestone #1 was not directly closed or edited; its existing due date was not changed. Close the milestone from GitHub if administrative closure is required.
4. No new test, build, CI run, or historical secret scan was performed during this closeout.
5. The available PR review results did not show formal reviews for PRs #23–#26; this report does not claim that approvals occurred.
6. No Sprint Review or Retrospective meeting record was supplied.

The Sprint is recorded as administratively closed at the Product Owner's direction on 11 December 2026. These remaining GitHub metadata and governance notes are intentionally disclosed rather than represented as completed.
