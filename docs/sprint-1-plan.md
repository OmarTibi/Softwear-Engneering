# BOOKIN | SPRINT 1 PLAN & CLOSEOUT

**Project:** Bookin — Digital Booking Platform  
**Course:** Software Engineering (Practical) — Section 101  
**Team:** Bookin Team  
**Sprint:** Sprint 1 — Foundation & Account Access  
**Planning window:** 10–23 December 2026 (two-week planning assumption)  
**Closeout date:** 11 December 2026  
**Status:** Closed early at the Product Owner's direction

> This document records the implemented Sprint 1 increment and its closeout. The original planning window and 23 December milestone due date are retained as planning history; the Product Owner requested administrative closure on 11 December. No new tests or builds were run as part of this closeout.

## 1. Sprint Goal

Deliver a runnable Flutter application using Material 3, connected to Supabase services and PostgreSQL, with the first account-access journey:

- A visitor can register as a **Customer** or **Provider**.
- A registered user can sign in and restore an existing session.
- A signed-in user can sign out.
- Signed-out users cannot access protected application content.
- The repository has an initial GitHub Actions quality workflow.

The Sprint 1 increment is a foundation and account-access flow. It is not the complete Bookin booking platform.

## 2. Technical Baseline

The approved baseline from the Project Proposal is:

| Area | Technology |
| --- | --- |
| Client | Flutter / Dart |
| UI | Material 3 |
| Backend platform | Supabase |
| Authentication | Supabase Auth |
| API / data access | PostgREST and Supabase Flutter SDK |
| Database | PostgreSQL managed by Supabase |
| Source control / review | Git and GitHub |
| Project tracking | GitHub Projects |
| Automated quality pipeline | GitHub Actions |

**Architecture:** Flutter client → Supabase Auth / PostgREST → PostgreSQL managed by Supabase.

The earlier Bookin.pdf mentions “MySQL (Supabase)”. The Project Proposal is the selected technical baseline for this sprint, so PostgreSQL is used. No separate Node.js or Laravel backend is part of the approved architecture.

## 3. Sprint Capacity and Commitment

| Item | Planned value |
| --- | ---: |
| Team size | 4 members |
| Duration | 2 weeks |
| Available time | 3 hours per member per week |
| Focus factor | 0.8 |
| Estimated capacity | 4 × 2 × 3 × 0.8 = 19.2 hours |
| Rounded capacity | Approximately 20 hours |
| Sprint commitment | 12 story points |

## 4. Selected Sprint Backlog

| ID | GitHub issue | Type | Points | Closeout |
| --- | --- | --- | ---: | --- |
| EN-01 | [#1 Project Setup & Configuration](https://github.com/OmarTibi/Softwear-Engneering/issues/1) | Technical enabler | 2 | Closed |
| US-01 | [#2 Create a Bookin Account](https://github.com/OmarTibi/Softwear-Engneering/issues/2) | User story | 5 | Closed |
| US-02 | [#3 Sign In](https://github.com/OmarTibi/Softwear-Engneering/issues/3) | User story | 3 | Closed |
| US-03 | [#4 Sign Out](https://github.com/OmarTibi/Softwear-Engneering/issues/4) | User story | 1 | Closed |
| EN-02 | [#5 Initial GitHub Actions CI Workflow](https://github.com/OmarTibi/Softwear-Engneering/issues/5) | Technical enabler | 1 | Closed |
| | **Total** | | **12** | |

## 5. Delivered Increment

### EN-01 — Project Setup & Configuration

- Flutter/Dart project structure and Material 3 application shell are in the repository.
- Supabase Flutter SDK configuration is documented in the README.
- The repository contains a PostgreSQL-backed public.profiles migration linked to auth.users.
- The profile model stores the account type (customer / provider) and does not store plain-text passwords.
- The migration enables Row Level Security, defines the user's own-profile read policy, and creates a linked profile on signup.
- env.json is ignored by Git; env.example.json contains the client-safe Publishable Key, not a Supabase service-role key.
- The README documents setup, local configuration, run commands, project structure, and CI.

### US-01 — Create a Bookin Account

- Registration supports Customer and Provider account types.
- Required-field, email, password, confirmation, and duplicate-email feedback are implemented.
- Supabase Auth handles account credentials; the profile record carries the account type.
- The Product Owner confirmed on 11 December 2026 that the Customer account flow was manually tested and worked.
- The Provider profile verification was previously recorded in [Issue #1](https://github.com/OmarTibi/Softwear-Engneering/issues/1).

### US-02 — Sign In

- Email/password sign-in is implemented.
- Invalid credentials and empty fields receive feedback.
- The app restores an existing Supabase Auth session and identifies the account type.
- Automated Flutter coverage for the sign-in flow is included in the existing CI evidence below.

### US-03 — Sign Out

- A visible Sign Out action ends the Supabase Auth session.
- The app returns to the welcome screen.
- The authentication gate prevents access to protected content after sign-out.
- Automated Flutter coverage for sign-out and protected navigation is included in the existing CI evidence below.

### EN-02 — Initial GitHub Actions CI Workflow

- Workflow: .github/workflows/flutter-ci.yml
- Triggers: push, pull_request, and manual dispatch.
- Job order: lint → test → build, enforced with needs.
- Flutter/Dart dependency caching is enabled.
- The test job measures line coverage and enforces a 70% minimum.
- The build job creates a debug Android APK.
- No custom Actions secrets are required for this test/build workflow.

## 6. Existing CI Evidence

The latest successful run available at closeout is **Flutter CI Run #30**:

- [Run #30 — GitHub Actions](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48676162637)
- Branch: main
- Commit: 51cdcdbe91270701a8ff329688905597ae802e6b
- Trigger: push
- Result: **Success**

| Job / gate | Recorded result |
| --- | --- |
| Lint (format + analyze) | Passed |
| Test (coverage) | **32 tests passed** |
| Coverage gate | **89.1% — 254 of 285 lines**, above the 70% target |
| Build (debug APK) | Passed |

Run #30 is existing repository evidence from 10 December 2026. It was not started or repeated during this closeout. The Flutter tests use a fake/in-memory auth repository; they are not a live Supabase integration test.

See [CI evidence](flutter-ci-run-2.md) for the run history and initial screenshot.

## 7. Team Responsibilities

| Team member | Primary role | Sprint 1 focus |
| --- | --- | --- |
| Omar Ghazi Altibi | Product Owner | Requirements, priorities, acceptance criteria, README, product acceptance |
| Mohammed Zyad Ali Al Jerjawi | Scrum Master | Scrum coordination, GitHub workflow/board, blockers, CI coordination |
| Mahmoud Asaad Dalloul | Flutter UI / Customer flows | Flutter shell, registration/sign-in/sign-out UI, validation, navigation |
| Khalil Ibrahim Omar Hassouna | Supabase / Provider flows | Supabase/PostgreSQL, Auth, profile/role data, integration work |

All team members contribute to integration, testing, review, and delivery.

## 8. Out of Scope — Retained in the Product Backlog

The following 17 stories were not part of Sprint 1 and remain in the backlog:

- US-04 — Password reset.
- US-05 to US-07 — Public listings, listing details, and categories.
- US-08 to US-10 — Text search and price/rating filters.
- US-11 to US-13 — Reservation date/time selection, request submission, and request tracking.
- US-14 to US-17 — Provider listings, availability, and incoming requests.
- US-18 to US-20 — Favorites, profile editing, and notifications.

No Sprint 2 feature work was started as part of this closeout.

## 9. Closeout Notes and Explicit Limitations

- The Product Owner's Customer-flow confirmation is recorded as a manual acceptance statement; this assistant did not run or repeat tests.
- Existing CI Run #30 is cited as historical evidence; no new workflow run was requested.
- A full scan of every historical Git commit for accidentally committed secrets was not performed during this closeout. The current .gitignore excludes env.json, and the tracked example uses a Publishable Key. This note is not a claim that a historical secret scan passed.
- The connected GitHub actions used for this update can change repository files and issue states, but do not expose mutation of GitHub Projects v2 status fields or milestone state. The five Sprint 1 issue states are closed; the Project Board's custom Status field and Milestone #1 metadata still require a manual GitHub UI update if they do not move automatically.
- No Sprint Review or Retrospective meeting record was supplied, so this document does not claim those ceremonies occurred.
- Formal review records for PRs #23–#26 were not present in the available review results; no approval is claimed here.

## 10. Closeout Decision

At the Product Owner's direction, Sprint 1 is administratively closed on **11 December 2026**. GitHub Issues #1–#5 are the five Sprint 1 items; the remaining 17 product stories stay open in the backlog. The original 23 December 2026 milestone due date is retained as planning history.

- [Project Board](https://github.com/users/OmarTibi/projects/1)
- [Sprint 1 Milestone](https://github.com/OmarTibi/Softwear-Engneering/milestone/1)
- [Repository](https://github.com/OmarTibi/Softwear-Engneering)

## 11. Source References

- Bookin_Project_Proposal.pdf — product context, technical stack, architecture, roadmap, team roles, and deliverables.
- Bookin User Stories and Feature List.pdf — the 20 Product Backlog stories, priorities, dependencies, and acceptance criteria.
- Bookin.pdf — earlier project proposal; its MySQL wording is recorded as a source conflict.
- Bookin_Team_Sprint1_Planning.pdf — original Sprint 1 scope, 12-point commitment, capacity, and responsibilities.
- Week 3 — Agile & Team Project Kickoff.
- Week 4 — Software Quality Engineering.
- Week 5 — CI/CD Fundamentals.
- Git Assignment 1 and Week 1 / Week 2 Git materials.
