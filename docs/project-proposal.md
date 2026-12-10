# Bookin Project Proposal

Bookin Team · Section 101 · Software Engineering (Practical)

Bookin is a Flutter booking platform for discovering and comparing hotels, places, and services before requesting a reservation. Customers can review listing details, photos, virtual tours, maps, prices, ratings, and availability. Providers publish and maintain services, manage appointment availability, and review incoming requests. Guests can browse public listings.

## Feature areas

- Account access
- Browse listings
- Search and filters
- Reservation requests
- Manage services
- Requests and account tools

In-app chat, ratings and comments, and personalization are optional enhancements. Story-level priorities and acceptance criteria are in the [Product Backlog](product-backlog.md).

## Technical stack

Flutter (Dart) and Material 3 provide the client. The Supabase Flutter SDK connects to Supabase Auth and PostgREST. Supabase-managed PostgreSQL stores project data. The team uses GitHub for version control and review, GitHub Projects for tracking, Flutter Test and manual verification for quality, and GitHub Actions for planned automation.

## Timeline

| Sprint | Weeks | Planned increment |
| --- | --- | --- |
| 1 | 3–4 | Project foundation and account access |
| 2 | 5–6 | Listings, categories, offer cards, and details |
| 3 | 7–8 | Search, price and rating filters, and favorites |
| 4 | 9–10 | Date and appointment selection, request submission, and request views |
| 5 | 11–12 | Provider service and availability management, profiles, and notifications |
| 6 | 13–14 | Final testing and presentation |

The project targets working core workflows, role-appropriate access, and at least 70% measured automated test coverage. Final deliverables include source code, documentation, test results, presentation slides, and a demo video.

Source: *Bookin Project Proposal*, pages 1–6.
