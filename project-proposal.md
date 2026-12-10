# Bookin Project Proposal

**Course:** Software Engineering (Practical)  
**Team:** Bookin Team  
**Section:** 101  
**Product Owner:** Omar Ghazi Altibi  
**Product Owner email:** oaltibi@smail.ucas.edu.ps  
**Proposal date:** 15 November 2026  
**Repository:**
[OmarTibi/Softwear-Engneering](https://github.com/OmarTibi/Softwear-Engneering)

> This Markdown file is a repository-ready transcription and
> organization of the approved six-page Bookin Project Proposal. It
> describes the product scope and planned outcomes; it does not claim
> that every proposed feature has already been implemented.

## 1. Project Overview

Bookin is a Flutter-based digital booking platform that enables
customers to discover and compare hotels, places, and services before
requesting a reservation. Customers can review photos, virtual tours,
interactive maps, prices, ratings, and availability, then submit and
track reservation requests. Service providers can publish listings,
maintain service details and availability, and manage incoming booking
requests.

## 2. Problem Statement

Customers often need to visit several websites or contact providers
separately to understand a place, compare prices, check availability,
and decide whether an option meets their needs. Photos alone may not
communicate the real layout or surroundings, which can leave customers
uncertain before they submit a reservation request.

Service providers also need an organized way to present their services,
keep information and availability up to date, and manage customer
inquiries and booking requests.

Bookin addresses these problems by bringing listing discovery, virtual
exploration, comparison, reservation requests, and reservation
management together in one platform.

## 3. Target Users

| User type                               | Description                                                               | Main goals                                                                                                                                                                                                           | Pain points addressed                                                                                                                                                            |
|-----------------------------------------|---------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Primary: Customer**                   | People looking to book a hotel, place, or listed service.                 | Discover suitable places and services; review photos, virtual tours, maps, and listing details; compare prices, ratings, and availability; choose dates or appointment times; submit and track reservation requests. | Information is scattered across different websites; customers spend time contacting providers; availability may be unclear; photos may not show the real layout or surroundings. |
| **Primary: Provider**                   | Hotels and businesses that publish places or services customers can book. | Publish service listings; add and maintain descriptions and photos; update availability and appointment times; view and manage incoming booking requests.                                                            | Service information and availability may require manual updates; inquiries and booking requests can be difficult to organize.                                                    |
| **Secondary: Guest visitor (optional)** | A visitor who explores the platform before creating an account.           | Browse public listings, review available service information, and decide whether Bookin offers a suitable option before registering.                                                                                 | Limited ability to save preferences or complete actions that require an account.                                                                                                 |

## 4. Core Features — Must-Have MVP Feature Areas

The proposal defines six core feature areas:

1.  **Account access:** Register, sign in, use guest access, and recover
    passwords.
2.  **Browse listings:** View hotels and services, offers, photos, and
    listing details.
3.  **Search and filters:** Search listings and filter results by price
    and rating.
4.  **Reservation requests:** Choose reservation dates or appointment
    times and submit a request.
5.  **Manage services:** Providers add a service title, description,
    type, photos, and appointment availability.
6.  **Requests and account tools:** View reservation requests and use
    profile, favorites, and notifications.

The detailed user stories, acceptance criteria, dependencies, and
story-level priorities are maintained in
[`product-backlog.md`](product-backlog.md).

## 5. Additional Features — Nice-to-Have

These enhancements are planned only if time permits, after the core MVP
workflows are stable:

- **In-app chat:** Allow customers and providers to communicate about a
  reservation.
- **Ratings and comments:** Let customers share feedback after using a
  service.
- **Personalization:** Offer language, night-mode, font-size, and
  sharing settings.

## 6. Technical Stack

| Area                          | Selected technology                    | Purpose / notes                                                                                       |
|-------------------------------|----------------------------------------|-------------------------------------------------------------------------------------------------------|
| Frontend framework            | Flutter (Dart)                         | Cross-platform mobile application development from a shared codebase.                                 |
| UI / styling                  | Material 3                             | Consistent interface built with Flutter widgets.                                                      |
| Additional frontend libraries | Not specified yet                      | Select only libraries required by the agreed MVP implementation.                                      |
| Backend platform              | Supabase (BaaS)                        | Managed authentication and application data services.                                                 |
| API                           | REST API (PostgREST)                   | Gives the Flutter application permitted access to database resources through REST endpoints.          |
| Authentication                | Supabase Auth                          | User registration, sign-in, and authentication flows.                                                 |
| Database                      | PostgreSQL managed by Supabase         | Relational database for users, providers, services, reservations, and related records.                |
| ORM / data access             | No ORM specified; Supabase Flutter SDK | Application access to Supabase services and data.                                                     |
| Version control               | Git / GitHub                           | Source control, collaboration, and code review.                                                       |
| Project tracking              | GitHub Projects                        | Organizes and tracks project work and tasks.                                                          |
| Testing                       | Flutter Test + manual testing          | Tests core workflows and usability.                                                                   |
| CI/CD                         | GitHub Actions                         | Automation was planned in the proposal; the current repository contains the initial Flutter workflow. |

## 7. System Architecture

Bookin follows a client–backend–database architecture:

**Customer / Provider / Guest → Flutter Client (Material 3) → Supabase
Auth / PostgREST → PostgreSQL managed by Supabase**

- **Customer / Provider / Guest:** Uses the application according to the
  permissions available to the user type.
- **Flutter Client:** Displays listings, search and filters, listing
  details, reservation requests, profiles, favorites, and provider
  tools.
- **Supabase Services:** Supabase Auth handles user identity; Supabase
  REST API (PostgREST) provides the permitted data-access interface.
- **PostgreSQL Database:** Stores accounts, listings, services,
  availability, reservation requests, and related records.

The Supabase Flutter SDK connects the Flutter application to Supabase
services and data. No separate Node.js or Laravel backend is part of the
selected project stack.

### Database source clarification

The older `Bookin.pdf` contains the wording **“MySQL (Supabase)”** on
page 4. The later approved `Bookin_Project_Proposal.pdf` selects
**PostgreSQL (Supabase)** on pages 2–3 and describes Supabase Auth /
PostgREST → PostgreSQL. The project baseline follows the later Project
Proposal: **PostgreSQL managed by Supabase**. The older wording is
recorded as a source inconsistency, not combined with the approved
stack.

## 8. Project Timeline

The project is planned as six two-week sprints, following the Week 3
course timeline.

| Sprint   | Course weeks | Planned focus / features                                                       | Expected increment                                                            |
|----------|--------------|--------------------------------------------------------------------------------|-------------------------------------------------------------------------------|
| Sprint 1 | 3–4          | Project setup, requirements, interface structure, and user authentication.     | Configured project foundation and a working initial authentication flow.      |
| Sprint 2 | 5–6          | Service listings, categories, offer cards, and service details.                | Users can browse categories and open service details.                         |
| Sprint 3 | 7–8          | Search, price/rating filters, and saved/favorite listings.                     | Users can search, filter, and save relevant listings.                         |
| Sprint 4 | 9–10         | Reservation and appointment selection, request submission, and request views.  | Customers can submit and view reservation requests.                           |
| Sprint 5 | 11–12        | Provider service management, appointment updates, profiles, and notifications. | Providers can manage services and availability; account tools are integrated. |
| Sprint 6 | 13–14        | Final testing and presentation preparation.                                    | Integrated, tested release candidate and final presentation materials.        |

## 9. Success Criteria

The project will be considered successful if:

- All core MVP features are implemented and working.
- Users can complete the primary workflows without critical errors.
- The codebase is documented, organized, and maintainable.
- Automated test coverage reaches at least **70%**, measured using the
  selected test tooling.
- The application is responsive and user-friendly on the supported test
  devices.
- Security best practices are followed, including authentication, input
  validation, and access restrictions by user role.

### Project-specific acceptance outcomes

- A customer can find a listing, review its details, choose reservation
  dates or appointment times, and submit a reservation request
  successfully.
- A customer can view relevant reservation requests and account
  information.
- A provider can add or update a service and manage its available
  appointment times.
- Search and filters return listings that match the selected criteria.

## 10. Risks and Mitigation

| Risk                                         | Likelihood | Impact | Mitigation                                                                                                                    |
|----------------------------------------------|------------|--------|-------------------------------------------------------------------------------------------------------------------------------|
| Outdated service or appointment availability | Medium     | High   | Allow providers to update availability and test the reservation flow regularly.                                               |
| Unauthorized access or exposure of user data | Medium     | High   | Use secure authentication, validate inputs, restrict account actions by role, and review database access policies.            |
| Project scope exceeds the semester schedule  | High       | Medium | Prioritize MVP features, plan work by sprint, review progress, and focus on core features.                                    |
| Uneven team progress or integration delays   | Medium     | Medium | Assign issues clearly, communicate frequently, use small commits and reviewed pull requests, and integrate changes regularly. |

## 11. Team Roles and Responsibilities

The roles below describe each member’s primary focus. All team members
remain involved in coding, testing, review, and integration.

| Team member                  | Role / primary focus                    | Responsibilities                                                                                                                                                                                                 |
|------------------------------|-----------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
| Omar Ghazi Altibi            | Product Owner                           | Maintains and prioritizes the Product Backlog, clarifies customer and provider needs, communicates requirements, and reviews completed work against acceptance criteria. Also contributes to coding and testing. |
| Mohammed Zyad Ali Al Jerjawi | Scrum Master                            | Facilitates Scrum activities, supports team coordination, tracks Sprint progress, and helps remove blockers. Also contributes to coding and testing.                                                             |
| Mahmoud Asaad Dalloul        | Developer — Flutter UI / Customer Flows | Contributes to the Flutter interface, navigation, customer-facing flows, integration, and testing as coordinated by the team.                                                                                    |
| Khalil Ibrahim Omar Hassouna | Developer — Supabase / Provider Flows   | Contributes to Supabase integration, provider-facing flows, data handling, and testing as coordinated by the team.                                                                                               |

## 12. Deliverables

- Working Bookin application built with Flutter.
- Source code maintained in the team GitHub repository.
- Project documentation: README, API documentation, and user guide.
- Test suite and test results, including measured coverage.
- Final presentation slides.
- Project demonstration video.

## 13. Backlog Priority Alignment Note

The Project Proposal groups six broad feature areas under “Core Features
— Must-Have for MVP.” The separate User Stories and Feature List
document assigns priorities at the individual-story level: **14 Must, 5
Should, and 1 Nice-to-have**. For sprint selection, retain the
story-level priority and acceptance criteria in
[`product-backlog.md`](product-backlog.md). The Product Owner should
confirm any intended difference between the broad proposal feature
grouping and individual story priorities during backlog refinement.

## Sources

- *Bookin Project Proposal*, Week 3 — Agile & Team Project Kickoff,
  Activity 2, pages 1–6.
- *Bookin User Stories and Feature List*, pages 2–8.
- *Bookin.pdf*, page 4, recorded only for the older MySQL wording noted
  above.
