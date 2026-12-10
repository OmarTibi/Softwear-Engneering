# BOOKIN --- SPRINT 1 PLANNING

## Revised version aligned with the Project Proposal, Product Backlog, and course assignments

  -----------------------------------------------------------------------
  Field                               Details
  ----------------------------------- -----------------------------------
  Course                              Software Engineering (Practical)

  Section / Team                      101 / Bookin Team

  Sprint                              Sprint 1 --- Two weeks (Weeks 3--4)

  Start / End                         To be confirmed by the team

  Prepared by                         Mohammed Zyad Ali Al Jerjawi ---
                                      Scrum Master

  Technical baseline                  Flutter • Supabase • PostgreSQL

  Document status                     Revised planning draft --- team
                                      confirmation required
  -----------------------------------------------------------------------

------------------------------------------------------------------------

## 1. Executive Summary

Sprint 1 establishes the technical foundation for Bookin and delivers
the first authenticated user journey. The planned increment covers
project setup, customer/provider account registration, sign-in,
sign-out, and initial GitHub Actions workflow setup (EN-02).

This revision keeps the original two-week plan and 20-hour team effort,
but corrects its alignment with the approved Bookin Project Proposal and
the 20-story Product Backlog. It separates technical enablers from
Product Backlog user stories, gives sign-out its own backlog ID, aligns
assignments with the team roles in the Project Proposal, and makes the
database choice explicit.

**Technical baseline for this revised plan:** Flutter (Dart), Material
3, Supabase, Supabase Auth, Supabase REST API (PostgREST), PostgreSQL
managed by Supabase, and the Supabase Flutter SDK. The Project Proposal
is the selected technical reference. The earlier `Bookin.pdf` mentions
"MySQL (Supabase)"; that inconsistency is recorded in Section 15 and is
not used as the technical baseline here.

> This is a planning document. It does not claim that the repository,
> database, tests, CI workflow, screenshots, or features have already
> been implemented. Evidence must be added after the team completes the
> work.

## 2. Project Context and Sprint Goal

### 2.1 Product context

Bookin is a Flutter-based digital booking platform. Customers discover
and compare hotels, places, and services, review listing information,
and submit and track reservation requests. Providers publish listings,
maintain service information and availability, and manage incoming
requests.

### 2.2 Sprint Goal

**By the end of Sprint 1, the team will have a runnable Flutter project
connected to Supabase/PostgreSQL and a working first account-access
flow: a visitor can register as a Customer or Provider, a registered
user can sign in and securely sign out.** A simple authenticated placeholder
route may support sign-in. The standalone dashboard is deferred.

The goal is intentionally limited to the project foundation and
authentication. Listing discovery, search, reservations, provider
listing management, and other broader MVP workflows remain in later
sprints according to the Project Proposal roadmap.

### 2.3 Sprint 1 scope

**In scope**

-   Flutter/Dart project structure and Material 3 application shell.
-   Supabase project configuration and PostgreSQL connectivity.
-   Supabase Auth registration, sign-in, sign-out, and session handling.
-   A Customer/Provider account-type value associated with the
    authenticated account.
-   Basic protected navigation and initial GitHub Actions CI workflow setup.
-   README setup instructions, GitHub collaboration workflow, and
    focused tests.

**Out of scope for this sprint**

-   Public listing browsing and listing details (US-05, US-06, US-07).
-   Text search and price/rating filters (US-08, US-09, US-10).
-   Reservation date/time selection, request submission, and request
    tracking (US-11, US-12, US-13).
-   Provider listing creation/editing and availability management
    (US-14, US-15, US-16).
-   Incoming provider requests, favorites, profile editing, and
    notifications (US-17 to US-20).
-   Password reset (US-04); retain it in the backlog for later
    prioritization.
-   Nice-to-have features such as chat, ratings/comments, and
    personalization.

## 3. Technical Baseline

The following choices are taken from `Bookin_Project_Proposal.pdf`,
Section 6 and Section 7.

  -----------------------------------------------------------------------
  Area                    Selected technology     Use in Sprint 1
  ----------------------- ----------------------- -----------------------
  Frontend                Flutter (Dart)          Cross-platform mobile
                                                  client and screens

  UI                      Material 3              Consistent Flutter
                                                  interface

  Backend platform        Supabase (BaaS)         Managed authentication
                                                  and application data
                                                  services

  API                     REST API (PostgREST)    Permitted data access
                                                  from the Flutter client

  Authentication          Supabase Auth           Registration, sign-in,
                                                  sign-out, and session
                                                  identity

  Database                PostgreSQL (Supabase)   Relational storage for
                                                  accounts and future
                                                  booking data

  Data access             Supabase Flutter SDK;   Flutter access to
                          no ORM specified        Supabase services and
                                                  data

  Version control         Git / GitHub            Source control,
                                                  collaboration, and code
                                                  review

  Project tracking        GitHub Projects         Sprint board and task
                                                  tracking

  Testing                 Flutter Test + manual   Automated tests and
                          testing                 user-flow verification

  CI/CD                   GitHub Actions          Initial workflow (EN-02)
  -----------------------------------------------------------------------

**Architecture:** Flutter client → Supabase services (Supabase Auth and
PostgREST) → PostgreSQL database managed by Supabase.

The Project Proposal explicitly states that a separate Node.js or
Laravel backend is not part of the selected stack. Do not add a separate
backend framework or a MySQL database to this Sprint 1 plan unless the
team formally changes and re-approves the architecture.

### 3.1 Account type and data handling

The Sprint 1 requirement is to distinguish Customer and Provider
accounts. The team must agree on the profile/role data model associated
with the Supabase Auth user and document it in the README or technical
notes. The exact table name, columns, and access policies are
implementation decisions that must be confirmed during development.

Supabase Auth should manage authentication credentials. Do not create a
separate application table that stores users' plain-text passwords.
Database access restrictions must follow the account role; the precise
policies should be designed and tested by the team.

## 4. Team Information and Responsibilities

Primary areas below follow `Bookin_Project_Proposal.pdf`, Section 11.
All team members remain involved in coding, testing, review, and
integration.

  -----------------------------------------------------------------------
  Team member             Scrum role / primary    Sprint 1 responsibility
                          focus                   
  ----------------------- ----------------------- -----------------------
  Omar Ghazi Altibi       Product Owner           Clarify account
                                                  requirements,
                                                  prioritize backlog,
                                                  confirm
                                                  Customer/Provider
                                                  behavior, review
                                                  acceptance criteria,
                                                  and accept the
                                                  increment

  Mohammed Zyad Ali Al    Scrum Master            Facilitate Scrum
  Jerjawi                                         activities, coordinate
                                                  GitHub workflow and
                                                  board, track blockers,
                                                  and support integration
                                                  and review

  Mahmoud Asaad Dalloul   Developer --- Flutter   Flutter application
                          UI / Customer Flows     shell,
                                                  registration/login UI,
                                                  client-side validation,
                                                  navigation, and UI
                                                  tests

  Khalil Ibrahim Omar     Developer --- Supabase  Supabase/PostgreSQL
  Hassouna                / Provider Flows        setup, authentication
                                                  integration,
                                                  profile/role data,
                                                  provider-related
                                                  account flow, and
                                                  integration tests
  -----------------------------------------------------------------------

## 5. Sprint Capacity and Estimation

  Item                                                           Value
  ------------------------------------- ------------------------------
  Team size                                                  4 members
  Sprint duration                                              2 weeks
  Available hours per member per week                                3
  Focus factor                                                     0.8
  Calculated capacity                     4 × 2 × 3 × 0.8 = 19.2 hours
  Rounded planning capacity                     Approximately 20 hours
  Planned effort                                              20 hours
  Planned story points                                       12 points

The 12-point commitment comprises the five issues in [Sprint 1 milestone](https://github.com/OmarTibi/Softwear-Engneering/milestone/1).

## 6. Selected Sprint Backlog

| ID | Item | Type | Priority | Points | Owner / lead |
| --- | --- | --- | --- | ---: | --- |
| EN-01 | [Project Setup & Configuration](https://github.com/OmarTibi/Softwear-Engneering/issues/1) | Technical enabler | Must for Sprint foundation | 2 | Whole Team |
| US-01 | [Create a Bookin Account](https://github.com/OmarTibi/Softwear-Engneering/issues/2) | Product Backlog story | Must | 5 | Mahmoud, Khalil, Omar |
| US-02 | [Sign In](https://github.com/OmarTibi/Softwear-Engneering/issues/3) | Product Backlog story | Must | 3 | Mahmoud, Khalil |
| US-03 | [Sign Out](https://github.com/OmarTibi/Softwear-Engneering/issues/4) | Product Backlog story | Must | 1 | Mahmoud, Khalil |
| EN-02 | [Initial GitHub Actions CI Workflow](https://github.com/OmarTibi/Softwear-Engneering/issues/5) | Technical enabler | Supporting / Week 5 follow-up | 1 | Omar |
| | **Total** | | | **12** | |

### 6.1 EN-01 --- Project Setup & Configuration (2 points)

**Purpose:** Set up the Flutter project, repository structure, Supabase
project connection, and initial documentation so all team members can
begin development consistently.

**Tasks**

-   [ ] Create the GitHub repository/docs structure and Sprint 1
    milestone --- Mohammed.
-   [ ] Configure Flutter/Dart dependencies and Material 3 application
    shell --- Mahmoud.
-   [ ] Configure the Supabase project and verify PostgreSQL access
    through the Supabase Flutter SDK --- Khalil.
-   [ ] Prepare README setup and environment instructions --- Omar.
-   [ ] Confirm that all four team members can clone and run the starter
    application --- Whole Team.

**Acceptance criteria**

1.  Given the repository is available, when a team member clones it,
    then the agreed project structure and starter files are available.
2.  Given the Flutter environment is configured, when a team member
    follows the README and runs the application, then the starter
    application launches successfully.
3.  Given the Supabase configuration is supplied securely, when the
    Flutter client performs an approved connectivity check, then it can
    reach the configured Supabase project and PostgreSQL-backed data
    service.
4.  Given the README is opened by a developer, then it explains
    prerequisites, setup, run/test steps, and how to provide local
    configuration without committing secrets.
5.  The database selected for this plan is PostgreSQL managed by
    Supabase; MySQL is not used in this revision.

### 6.2 US-01 --- Create a Bookin Account (5 points)

**Product Backlog reference:** US-01, Account access, Must, no
dependency.

The Product Backlog wording is recorded in US-01. Sprint 1 implementation covers both Customer and Provider account types.

**Tasks**

-   [ ] Build the registration screen and form states --- Mahmoud.
-   [ ] Add client-side required-field and email-format validation ---
    Mahmoud.
-   [ ] Integrate account creation with Supabase Auth --- Khalil.
-   [ ] Agree and implement the profile/role record associated with the
    authenticated user --- Khalil, with Omar confirming role meaning.
-   [ ] Handle duplicate-email and registration errors with clear
    messages --- Mahmoud and Khalil.
-   [ ] Prepare and run focused registration tests --- Whole Team.

**Acceptance criteria**

1.  Given a visitor opens registration, when the screen loads, then the
    registration form is displayed.
2.  Given a visitor enters valid required details and selects an allowed
    account type, when registration is submitted, then Supabase Auth
    creates the account and the app displays a success confirmation.
3.  Given the email is already registered, when registration is
    submitted, then the user receives an appropriate error message and
    no duplicate account is created.
4.  Given required details are invalid or the password does not meet the
    agreed policy, when registration is submitted, then validation
    feedback is displayed.
5.  Given registration succeeds, when the account profile/role is
    retrieved, then the selected Customer or Provider type is associated
    with the authenticated user.
6.  The app does not store plain-text passwords in its own application
    tables.

**Open refinement:** The source Product Backlog does not specify the
exact password-strength rules or profile schema. The team must agree
these details; do not invent them in the acceptance criteria.

### 6.3 US-02 --- Sign In (3 points)

**Product Backlog reference:** US-02, Account access, Must, depends on
US-01.

**Tasks**

-   [ ] Build the sign-in screen and form states --- Mahmoud.
-   [ ] Integrate sign-in with Supabase Auth --- Khalil.
-   [ ] Handle invalid credentials and authentication errors --- Mahmoud
    and Khalil.
-   [ ] Restore/read the authenticated session and retrieve the account
    type --- Khalil.
-   [ ] Route the authenticated user to the appropriate application
    screen --- Mahmoud.
-   [ ] Test valid and invalid sign-in flows --- Whole Team.

**Acceptance criteria**

1.  Given a registered user opens the sign-in screen, when the screen
    loads, then the sign-in form is displayed.
2.  Given a registered user enters valid credentials, when sign-in is
    submitted, then Supabase Auth authenticates the user and the app
    opens the appropriate authenticated screen.
3.  Given a user enters invalid credentials, when sign-in is submitted,
    then a clear error is displayed and protected content remains
    inaccessible.
4.  Given authentication succeeds, when the app reads the active
    session, then it can identify the authenticated user and their
    associated account type.
5.  Session behavior is verified using the Supabase Auth session
    mechanism selected by the team.

### 6.4 US-03 --- Sign Out (1 point)

**Product Backlog reference:** US-03, Account access, Must, depends on
US-02.

**Tasks**

-   [ ] Add a visible sign-out action --- Mahmoud.
-   [ ] Call the Supabase Auth sign-out operation and clear the active
    app state --- Khalil.
-   [ ] Return the user to the sign-in or welcome screen --- Mahmoud.
-   [ ] Verify that a signed-out user cannot reopen the protected
    route without signing in --- Whole Team.

**Acceptance criteria**

1.  Given a user is signed in, when they choose Sign Out, then the
    Supabase Auth session ends.
2.  After sign-out, the user returns to the sign-in or welcome screen.
3.  Given a signed-out user attempts to open a protected route
    route, when access is requested, then access is blocked and the user
    is directed to sign in.

### 6.5 EN-02 — Initial GitHub Actions CI Workflow (1 point)

**Status:** Under Construction.

- [ ] Prepare `.github/workflows/flutter-ci.yml` for pushes and pull requests.
- [ ] Start the Flutter/Dart lint, test, and build workflow.

Complete the job ordering, dependency caching, automated coverage checks,
README pipeline notes, and evidence collection in Week 5. Record the latest
green run and add screenshots in `/docs` after validation.

## 7. Task Assignments and Estimated Hours

The effort below preserves the original plan's 5 hours per member and
20-hour team total, while aligning primary work with the roles in the
Project Proposal.

### Omar Ghazi Altibi --- Product Owner (5 hours)

  -----------------------------------------------------------------------
  Task                                                              Hours
  ------------------------------ ----------------------------------------
  Confirm Customer/Provider                                             1
  registration wording and       
  account-type expectations with 
  the team                       

  Prepare README project                                                1
  overview, setup notes, and     
  architecture summary           

  Begin the initial GitHub Actions workflow                           1

  Support registration                                                  1
  integration and                
  prepare/execute role-focused   
  test cases with Khalil         

  Perform Product Owner                                                 1
  verification and record        
  feedback for Sprint 2          

  **Total**                                                         **5**
  -----------------------------------------------------------------------

### Mohammed Zyad Ali Al Jerjawi --- Scrum Master (5 hours)

  -----------------------------------------------------------------------
  Task                                                              Hours
  ------------------------------ ----------------------------------------
  Organize GitHub                                                       1
  repository/docs structure and  
  Sprint 1 milestone             

  Set up the agreed GitHub Flow                                         1
  process and GitHub Project     
  board                          

  Coordinate Flutter/Supabase                                           1
  integration and dependencies   

  Facilitate scheduled team                                             1
  check-ins and track blockers   

  Coordinate pull-request                                               1
  reviews, sprint progress, and  
  evidence collection            

  **Total**                                                         **5**
  -----------------------------------------------------------------------

### Mahmoud Asaad Dalloul --- Developer: Flutter UI / Customer Flows (5 hours)

  -----------------------------------------------------------------------
  Task                                                              Hours
  ------------------------------ ----------------------------------------
  Configure Flutter/Dart starter                                        1
  application and Material 3     
  shell                          

  Build registration screen and                                       1.5
  client-side validation         

  Build sign-in/sign-out screens                                      1.5
  and authentication navigation  
  states                         

  Verify protected navigation and authentication UI                   1

  **Total**                                                         **5**
  -----------------------------------------------------------------------

### Khalil Ibrahim Omar Hassouna --- Developer: Supabase / Provider Flows (5 hours)

  Task                                                                 Hours
  ------------------------------------------------------------------ -------
  Configure Supabase project and verify PostgreSQL connectivity            1
  Integrate registration with Supabase Auth                              1.5
  Define and implement the agreed account profile/role association         1
  Integrate sign-in, sign-out, and session/user retrieval                  1
  Run authentication and role-data integration checks                    0.5
  **Total**                                                            **5**

**Total estimated team effort: 20 hours.** These are planning estimates
and should be adjusted if the team's actual availability or
implementation complexity differs.

## 8. Definition of Done (DoD)

A Sprint item is complete only when all applicable conditions below are
satisfied:

-   [ ] All tasks for the item are completed.
-   [ ] All acceptance criteria are met and demonstrated.
-   [ ] Code follows the team's agreed Flutter/Dart conventions and is
    readable.
-   [ ] Relevant automated tests are written using the project's
    selected Flutter Test tooling and pass.
-   [ ] Tests include normal flows and important invalid/error cases.
-   [ ] Tests are focused and named clearly; apply Arrange--Act--Assert
    (AAA) where appropriate.
-   [ ] Integration/manual checks for the relevant user journey pass.
-   [ ] Automated test coverage target is at least 70%, measured with
    the agreed tooling and reported; this target is stated in the
    Project Proposal and Week 3 planning example.
-   [ ] Code is reviewed by at least one other team member.
-   [ ] The pull request is approved and merged into `main`.
-   [ ] No known critical bugs remain in the completed scope.
-   [ ] The Product Owner manually verifies the completed user flow.
-   [ ] README or relevant documentation is updated.
-   [ ] No passwords, private keys, or local secret files are committed.

**Testing-source clarification:** Week 4's classroom assignment uses
Java, Maven, and JUnit 5 for a separate Grade Calculator task. That
assignment is not Bookin's technology stack. For Bookin, use Flutter
Test as stated in the Project Proposal, while applying the Week 4
testing principles (AAA, focused tests, TDD where useful,
error/edge-case tests, and mocks for dependencies where appropriate).

## 9. Git Collaboration Workflow

### 9.1 Proposed workflow for Bookin: GitHub Flow

The team's Bookin workflow should use short-lived feature branches and
reviewed pull requests:

1.  Keep `main` as the shared stable branch.
2.  Pull the latest `main` before starting work.
3.  Create a focused branch for one task/story, for example:
    -   `feature/us-01-registration`
    -   `feature/us-02-sign-in`
    -   `feature/us-03-sign-out`
    -   `chore/en-02-initial-ci`
4.  Make small, focused commits with descriptive messages.
5.  Push the branch and open a Pull Request to `main`.
6.  Request at least one team review; address review comments.
7.  Merge only after approval and required checks pass.
8.  Delete the feature branch after merge, where appropriate.

### 9.2 How the Git assignments inform this workflow

-   **Week 1 --- Version Control:** apply staging, meaningful commits,
    remote push/pull, branches, and safe recovery practices.
-   **Week 2 --- Git Collaboration:** use feature branches, pull
    requests, code review, conflict resolution, and understand merge
    versus rebase.
-   **Git Assignment 1:** demonstrates GitFlow (including `develop`,
    release, and hotfix branches) and compares it with the simpler
    GitHub Flow. This does not mean Bookin must use both strategies.
-   **Omar's Week 2 Team Git assignment:** its screenshots and evidence
    refer to the separate Library Tracker exercise. It is useful as a
    learning reference for GitHub Flow, reviews, rebase/conflict
    handling, stash, and secret-file recovery, but it is not proof that
    those actions have been completed in the Bookin repository.

**Bookin decision proposed here:** use GitHub Flow to keep the
four-person team's workflow simple. Do not mix GitFlow's
`develop`/release/hotfix structure into the same workflow unless the
team and instructor explicitly choose GitFlow.

### 9.3 Repository safety rules

-   Never commit `.env`, passwords, service-role keys, private keys, or
    other secrets.
-   Store required CI secrets in GitHub Actions Secrets, not in source
    code.
-   Pull frequently and resolve conflicts carefully.
-   Do not rewrite shared/public branch history; rebase only a private
    feature branch when appropriate.
-   Keep commits small and messages descriptive.

## 10. Sprint Schedule

The original two-week structure is retained. Exact calendar dates and
meeting times must be confirmed by the team.

  -----------------------------------------------------------------------
  Period                              Planned activities
  ----------------------------------- -----------------------------------
  Week 1 --- Monday                   Sprint Planning; confirm backlog
                                      refinement; configure local Flutter
                                      environments; create
                                      repository/docs structure; begin
                                      Supabase/PostgreSQL setup

  Week 1 --- Wednesday                Team check-in; continue Supabase
                                      connectivity and account-role
                                      design; begin registration UI and
                                      Supabase Auth integration

  Week 1 --- Friday                   Team check-in; verify starter
                                      app/database access; continue
                                      registration; review first pull
                                      requests and GitHub board

  Week 1 --- Weekend                  Complete registration flow; test
                                      valid/invalid registration; begin
                                      sign-in UI and integration

  Week 2 --- Monday                   Team check-in; complete
                                      registration acceptance criteria;
                                      continue sign-in and session
                                      handling

  Week 2 --- Wednesday                Team check-in; complete
                                      sign-in/sign-out; integrate
                                      account-type retrieval; build the
                                      initial CI workflow structure

  Week 2 --- Friday                   Run focused automated and manual
                                      tests; check coverage; fix defects;
                                      complete code review; prepare and
                                      conduct Sprint Review; conduct
                                      Retrospective
  -----------------------------------------------------------------------

## 11. Team Check-ins (Stand-up Schedule)

  Item          Plan
  ------------- -----------------------------------------------
  Days          Monday, Wednesday, and Friday
  Duration      Maximum 15 minutes
  Time          To be confirmed by the team
  Location      Team meeting or online meeting
  Facilitator   Mohammed Zyad Ali Al Jerjawi --- Scrum Master

Each member reports: 1. What did I complete since the previous check-in?
2. What will I work on next? 3. Are there any blockers or obstacles?

The Scrum Master records blockers, follows up on them, and helps the
team resolve them. The current schedule is three check-ins per week; it
should not be described as a meeting held every calendar day.

## 12. Sprint Review Plan

**Date:** Last day of Sprint 1 --- to be confirmed.\
**Duration:** Approximately 1 hour.\
**Attendees:** Bookin Team and Instructor.

**Agenda**

1.  Review the Sprint Goal --- Scrum Master.
2.  Demonstrate the Flutter project setup and Supabase/PostgreSQL
    connectivity --- Development Team.
3.  Demonstrate Customer/Provider registration --- Development Team.
4.  Demonstrate sign-in and session handling --- Development Team.
5.  Demonstrate sign-out and protected-screen behavior --- Development
    Team.
6.  Review progress on the initial GitHub Actions workflow.
7.  Review incomplete items, defects, test results, and coverage
    evidence.
8.  Receive instructor feedback.
9.  Discuss and prioritize Sprint 2 backlog items --- Product Owner.

**Expected increment:** A runnable Flutter foundation connected to
Supabase/PostgreSQL, with a working registration, sign-in, and sign-out
flow. The initial CI workflow is under construction.

## 13. Sprint Retrospective Plan

**Date:** After the Sprint Review.\
**Participants:** All team members.

Discuss the following and record specific owners and due dates for each
action item.

  -----------------------------------------------------------------------
  Topic                               Prompts
  ----------------------------------- -----------------------------------
  What went well?                     Team communication, environment
                                      setup, clear responsibilities,
                                      useful reviews, and regular GitHub
                                      updates

  What did not go well?               Supabase/Auth integration
                                      difficulties, database
                                      configuration delays, unclear
                                      acceptance criteria, merge
                                      conflicts, or underestimated tasks

  What will we improve?               Earlier integration, smaller pull
                                      requests, more focused tests,
                                      clearer role/profile decisions,
                                      frequent board updates, and more
                                      balanced workload
  -----------------------------------------------------------------------

**Retrospective output:** At least two actionable improvements for
Sprint 2, each with an owner and target date. Do not pre-fill
retrospective outcomes as facts before the meeting occurs.

## 14. Risks and Mitigation

  --------------------------------------------------------------------------------
  Risk                  Likelihood        Impact            Mitigation
  --------------------- ----------------- ----------------- ----------------------
  Supabase Auth         Medium            High              Integrate and test a
  integration                                               small
  difficulties                                              registration/sign-in
                                                            flow early; document
                                                            errors and session
                                                            behavior

  PostgreSQL/Supabase   Medium            High              Confirm project
  configuration                                             configuration,
  problems                                                  connection settings,
                                                            and permitted data
                                                            access early; keep
                                                            secrets out of Git

  Customer/Provider     Medium            High              Product Owner confirms
  role data is unclear                                      role definitions and
                                                            the profile/role data
                                                            model before
                                                            implementation

  Integration delays    Medium            Medium            Agree interfaces
  between Flutter and                                       early, integrate
  Supabase                                                  incrementally, and use
                                                            reviewed pull requests

  Merge conflicts or    Medium            Medium            Use short-lived
  accidental                                                feature branches, pull
  shared-branch changes                                     regularly, review
                                                            diffs, and avoid
                                                            rewriting shared
                                                            history

  Team member           Medium            Medium            Share knowledge, keep
  unavailability                                            tasks visible, and
                                                            redistribute work when
                                                            necessary

  Sprint overcommitment Medium            High              Keep the 12-point commitment
                                                            and defer non-core work first.
  --------------------------------------------------------------------------------

## 15. Success Metrics

Sprint 1 is successful when the team can demonstrate the following
outcomes:

-   [ ] All team members can clone and run the Flutter starter
    application.
-   [ ] The repository structure and README setup instructions are
    available.
-   [ ] The application is configured to use Supabase with PostgreSQL,
    not MySQL.
-   [ ] A visitor can register successfully through Supabase Auth.
-   [ ] Customer/Provider account type is associated with the registered
    account according to the agreed data model.
-   [ ] A registered user can sign in.
-   [ ] Invalid sign-in attempts show a suitable error and do not expose
    protected content.
-   [ ] A signed-in user can sign out and return to the sign-in/welcome
    screen.
-   [ ] Protected route access is blocked after sign-out.
-   [ ] Selected acceptance criteria are met.
-   [ ] Relevant automated tests pass and manual user-flow checks are
    recorded.
-   [ ] Automated test coverage reaches the project target of at least
    70%, measured and reported using the agreed tooling.
-   [ ] No critical bugs remain in the completed Sprint 1 scope.
-   [ ] The team demonstrates the working increment during Sprint
    Review.

## 16. Week 4 and Week 5 Assignment Alignment

### 16.1 Week 4 --- Software Quality Engineering

The Week 4 course material teaches unit testing with Java/JUnit 5 and
Maven, the Arrange--Act--Assert (AAA) pattern, Test-Driven Development
(TDD), mocking, focused tests, and error/edge-case testing. Its weekly
Grade Calculator assignment is a separate course deliverable.

For Bookin: - Keep the Bookin implementation in Flutter/Dart. - Use
Flutter Test and manual testing, as stated in the Project Proposal. -
Apply the transferable testing practices: focused tests, AAA, meaningful
test names, error cases, TDD where practical, and mocks/fakes for
dependencies where appropriate. - Do not add Java/JUnit 5 or a Grade
Calculator to the Bookin application.

### 16.2 Week 5 --- CI/CD Fundamentals

The Project Proposal lists GitHub Actions as planned. The Week 5
homework requires a project pipeline with: - Code-style checks (choose a
Flutter/Dart-appropriate check and document the choice). - Automated
tests with at least 70% coverage. - Correct job ordering using `needs`
(for example, lint → test → build). - Triggers on `push` and
`pull_request`. - Cached dependencies. - A repository link and link to
the latest green run. - Screenshots saved in `/docs`. - A README section
explaining the pipeline and its secrets.

**Timing:** Sprint 1 includes the initial EN-02 workflow setup. Full validation and submission evidence are Week 5 follow-up work. The exact Flutter
lint/format commands and workflow file must be agreed and tested by the
team.

## 17. Deferred Backlog and Next Sprint Direction

The Project Proposal roadmap places browsing categories, listings, and
service details in Sprint 2 (Weeks 5--6), search and filters in Sprint
3, reservation workflows in Sprint 4, provider service management in
Sprint 5, and final testing/presentation in Sprint 6.

The following Product Backlog stories are therefore not part of Sprint
1: - US-04 password reset (Should). - US-05 to US-07 public browsing,
listing details, and categories. - US-08 to US-10 search and filters. -
US-11 to US-13 reservation selection, submission, and request viewing. -
US-14 to US-17 provider listing/availability/request management. - US-18
to US-20 favorites, profile, and notifications.

The Product Owner should refine and prioritize these items before Sprint
2. The roadmap is a plan, not evidence that the later features have
already been implemented.

## 18. Source Conflict Register and Decisions

  --------------------------------------------------------------------------------
  Topic                   What the sources say             Decision in this
                                                           revision
  ----------------------- -------------------------------- -----------------------
  Database                `Bookin.pdf`, Technical Stack,   Use PostgreSQL as
                          page 4 says "MySQL (Supabase)";  explicitly selected by
                          `Bookin_Project_Proposal.pdf`,   the user and recorded
                          Technical Stack, page 2 and      in the Project
                          Architecture, page 3 say         Proposal. Keep the
                          PostgreSQL managed by Supabase   MySQL wording in the
                                                           earlier PDF as a
                                                           documented source
                                                           conflict.

  Technical architecture  Project Proposal specifies       Use this exact stack as
                          Flutter, Material 3, Supabase,   Sprint 1 baseline.
                          PostgREST, Supabase Auth,        
                          Supabase Flutter SDK,            
                          PostgreSQL, and no separate      
                          Node.js/Laravel backend          

  Team primary focus      Sprint 1 original assigns        Follow the Project
                          Mahmoud mainly backend and       Proposal role
                          Khalil mainly frontend/database; definitions for the
                          Project Proposal page 5 assigns  revised task
                          Mahmoud Flutter UI/Customer      allocation.
                          Flows and Khalil                 
                          Supabase/Provider Flows          

  User-story IDs          Product Backlog has separate     Split sign-out out of
                          US-01 registration, US-02        the original login
                          sign-in, and US-03 sign-out      story and track it as
                                                           US-03.

  Project Setup           Not one of the 20 numbered       Retain as technical
                          Product Backlog stories; appears enabler EN-01, not as a
                          in the Week 3 Sprint 1 example   numbered user story.
                          and original Sprint 1 plan       

  Dashboard               Earlier plan included a shell.  Standalone dashboard deferred.

  Registration account    Project Proposal and original    Propose a Product
  type                    Sprint 1 plan require Customer   Backlog refinement so
                          and Provider account types;      the acceptance criteria
                          current US-01 is labelled        explicitly cover
                          Customer and uses generic        Customer/Provider.
                          visitor wording                  Product Owner approval
                                                           is required.

  Testing                 Project Proposal says Flutter    Use Flutter Test for
                          Test + manual testing; Week 4    Bookin; transfer Week 4
                          class material uses Java/JUnit 5 testing principles, not
                          for its separate Grade           its Java toolchain.
                          Calculator assignment            

  CI/CD                   Week 5 defines the pipeline.    EN-02 starts the workflow;
                                                            validation remains Week 5.

  Git workflow            Course material teaches GitFlow  Propose GitHub Flow for
                          and GitHub Flow; Git Assignment  Bookin; do not treat
                          1 demonstrates GitFlow and       Library Tracker
                          compares it with GitHub Flow;    screenshots as Bookin
                          Omar's Week 2 assignment         evidence.
                          evidence is from Library Tracker 

  Dates and evidence      Original Sprint 1 dates are "To  Leave dates and
                          be confirmed";                   evidence placeholders
                          repository/board/screenshots and for the team to
                          actual implementation evidence   complete.
                          are not verified by these PDFs   
  --------------------------------------------------------------------------------

## 19. Week 3 Evidence and Open Decisions

The [Bookin project board](https://github.com/users/OmarTibi/projects/1) contains 5 Sprint 1 cards and 17 Backlog cards. The [board screenshot](project-board-screenshot.png) records this setup.

- Confirm Sprint start and end dates and check-in times with the team.
- Confirm implementation details for the profile and access policies as needed.
- Record test results and measured coverage after running the tests.
- Complete Week 5 pipeline validation, README notes, and green-run evidence.

## 20. Team Commitment and Sign-off

We, the Bookin Team, commit to working collaboratively throughout
Sprint 1. We will communicate openly, complete assigned tasks, support
each other, follow the agreed Agile and Git collaboration practices, and
deliver a working foundation for the Bookin digital booking platform.

  ---------------------------------------------------------------------------------------------------------------------
  Team member             Signature                                              Date
  ----------------------- ------------------------------------------------------ --------------------------------------
  Omar Ghazi Altibi       \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

  Mohammed Zyad Ali Al    \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_
  Jerjawi                                                                        

  Mahmoud Asaad Dalloul   \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_

  Khalil Ibrahim Omar     \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_   \_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_\_
  Hassouna                                                                       
  ---------------------------------------------------------------------------------------------------------------------

**Submission target:** `/docs/sprint-1-plan.md`\
**Project:** Bookin --- Digital Booking Platform\
**Team:** Bookin Team --- Section 101

------------------------------------------------------------------------

## 21. Source References

1.  **Bookin_Project_Proposal.pdf** --- Project overview and users
    (pp. 1--2); selected technical stack and architecture (pp. 2--3);
    sprint roadmap and success criteria (p. 4); team roles (p. 5);
    deliverables (p. 6).
2.  **Bookin User Stories and Feature List.pdf** --- Feature-to-story
    mapping (p. 2); US-01 to US-04 (p. 3); US-05 to US-07 (p. 4); US-08
    to US-12 (p. 5); US-13 to US-17 (p. 6); US-18 to US-20 and INVEST
    criteria (pp. 7--8).
3.  **Bookin.pdf** --- Earlier project idea proposal; Technical Stack,
    page 4, contains the conflicting "MySQL (Supabase)" entry.
4.  **Bookin_Team_Sprint1_Planning.pdf** --- Original 11-page Sprint 1
    plan revised by this document.
5.  **Week 3 --- Agile & Team Project Kickoff** --- Sprint planning
    activity, capacity, estimation, and sample plan (pp. 58--64);
    required deliverables (p. 67); assessment rubric (pp. 68--69).
6.  **Week 1 --- Version Control System** --- Git staging, commits,
    branches, remotes, and recovery commands.
7.  **Week 2 --- Git Collaboration & Remote Workflows** --- GitFlow,
    GitHub Flow, merge/rebase, conflict resolution, and Pull Requests.
8.  **Git Assignment 1** --- GitFlow explanation and comparison with
    GitHub Flow.
9.  **Omar_120231558_Final --- Week 2** --- Team Git evidence and
    reflection for the separate Library Tracker project; used only as a
    learning reference, not Bookin implementation evidence.
10. **Week 4 --- Software Quality Engineering** --- JUnit 5, AAA, TDD,
    mocking, focused/error-case tests, and separate Grade Calculator
    assignment.
11. **CI CD Fundamentals --- Week 5** --- GitHub Actions concepts and
    Week 5 project-pipeline homework requirements.
