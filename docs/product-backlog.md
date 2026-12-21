# Bookin Product Backlog

Source: *Bookin User Stories and Feature List*, pages 2–8. The backlog contains 14 Must, 5 Should, and 1 Nice-to-have stories. [GitHub project board](https://github.com/users/OmarTibi/projects/1)

## [US-01 — Create a Bookin Account (Customer / Provider)](https://github.com/OmarTibi/Softwear-Engneering/issues/2)

### User Story

As a visitor, I want to create an account so that I can use Bookin features linked to my profile.

### Acceptance Criteria

- Given: I am on the registration screen
- When: I enter valid required details and submit
- Then: an account is created and I receive a success confirmation

### INVEST Note

Small, focused registration outcome; independently testable.

**Actor:** Customer

**Feature Area:** Account access

**Priority:** Must

**Dependencies:** None

## [US-02 — Sign In](https://github.com/OmarTibi/Softwear-Engneering/issues/3)

### User Story

As a registered user, I want to sign in so that I can access my account.

### Acceptance Criteria

- Given: I have a registered account
- When: I enter valid credentials
- Then: I am signed in and taken to the appropriate app screen

### INVEST Note

Independent login flow after account setup; testable with valid/invalid credentials.

**Actor:** Registered user

**Feature Area:** Account access

**Priority:** Must

**Dependencies:** US-01 ([#2](https://github.com/OmarTibi/Softwear-Engneering/issues/2))

.

## [US-03 — Sign Out](https://github.com/OmarTibi/Softwear-Engneering/issues/4)

### User Story

As a signed-in user, I want to sign out so that my account is not left open on a shared device.

### Acceptance Criteria

- Given: I am signed in
- When: I choose Sign Out
- Then: my session ends and I return to the sign-in or welcome screen

### INVEST Note

Small and independently verifiable session-ending behavior.

**Actor:** Signed-in user

**Feature Area:** Account access

**Priority:** Must

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3))

## [US-04 — Reset Password](https://github.com/OmarTibi/Softwear-Engneering/issues/6)

**Closed** via [PR #37](https://github.com/OmarTibi/Softwear-Engneering/pull/37) after Sprint 2.

**Delivery history** — Temporarily deferred from [Sprint 1](sprint-1-plan.md)
and retained in the backlog during [Sprint 2](sprint-2-review.md). The
[request and confirmation flow](../README.md#password-reset-request-us-04)
was implemented after Sprint 2. The request met the acceptance criterion
below, and the tester confirmed email delivery. See the
[verification record](us-04-recovery.md) for the separate recovery checks.

### User Story

As a user, I want to reset my password so that I can regain access if I forget it.

### Acceptance Criteria

- Given: I request a password reset using my registered email
- When: the request is accepted
- Then: the app confirms that reset instructions have been requested

### INVEST Note

Focused recovery flow; testable through request confirmation.

**Actor:** User

**Feature Area:** Account access

**Priority:** Should

**Dependencies:** US-01 ([#2](https://github.com/OmarTibi/Softwear-Engneering/issues/2))

## [US-05 — Browse Public Listings](https://github.com/OmarTibi/Softwear-Engneering/issues/7)

### User Story

As a guest, I want to browse public listings so that I can explore Bookin before creating an account.

### Acceptance Criteria

- Given: I open Bookin without signing in
- When: I open the listings area
- Then: public listings are displayed without requiring an account

### INVEST Note

Small read-only browsing capability; independently testable.

**Actor:** Guest visitor

**Feature Area:** Browse listings

**Priority:** Must

**Dependencies:** None

## [US-06 — View Listing Details](https://github.com/OmarTibi/Softwear-Engneering/issues/8)

### User Story

As a customer, I want to view listing details so that I can understand a place or service before requesting a reservation.

### Acceptance Criteria

- Given: listings are available
- When: I select a listing
- Then: its available details, photos, price information, and rating information are shown when provided

### INVEST Note

Focused detail screen; testable with sample listings.

**Actor:** Customer

**Feature Area:** Browse listings

**Priority:** Must

**Dependencies:** US-05 ([#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7))

## [US-07 — Browse Listing Categories](https://github.com/OmarTibi/Softwear-Engneering/issues/9)

### User Story

As a customer, I want to browse listing categories so that I can find the type of place or service I need.

### Acceptance Criteria

- Given: categories exist
- When: I open the browse screen
- Then: available categories are displayed and I can choose one to view related listings

### INVEST Note

Single category-browsing outcome; independently testable.

**Actor:** Customer

**Feature Area:** Browse listings

**Priority:** Must

**Dependencies:** US-05 ([#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7))

## [US-08 — Search Listings by Text](https://github.com/OmarTibi/Softwear-Engneering/issues/10)

### User Story

As a customer, I want to search listings by text so that I can find a specific place or service faster.

### Acceptance Criteria

- Given: listings exist
- When: I enter a search term and submit it
- Then: matching listings are shown or an empty-state message appears

### INVEST Note

Focused search behavior; clear input/output and test cases.

**Actor:** Customer

**Feature Area:** Search and filters

**Priority:** Must

**Dependencies:** US-05 ([#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7))

## [US-09 — Filter Listings by Price](https://github.com/OmarTibi/Softwear-Engneering/issues/11)

### User Story

As a customer, I want to filter listings by price so that I can focus on options within my budget.

### Acceptance Criteria

- Given: listings have price information
- When: I select a price range
- Then: only listings within that range are shown

### INVEST Note

One filter criterion; independently testable.

**Actor:** Customer

**Feature Area:** Search and filters

**Priority:** Should

**Dependencies:** US-05 ([#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7))

## [US-10 — Filter Listings by Rating](https://github.com/OmarTibi/Softwear-Engneering/issues/12)

### User Story

As a customer, I want to filter listings by rating so that I can compare options using user evaluations.

### Acceptance Criteria

- Given: listings have rating information
- When: I select a rating filter
- Then: listings matching the selected rating condition are shown

### INVEST Note

One filter criterion; testable with listings that have ratings.

**Actor:** Customer

**Feature Area:** Search and filters

**Priority:** Should

**Dependencies:** US-05 ([#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7))

## [US-11 — Select Reservation Date or Appointment Time](https://github.com/OmarTibi/Softwear-Engneering/issues/13)

### User Story

As a customer, I want to choose reservation dates or an appointment time so that I can request a suitable booking period.

### Acceptance Criteria

- Given: I am viewing a bookable listing
- When: I select an available date or appointment time
- Then: my selection is displayed before I submit the request

### INVEST Note

Focused selection step; availability display is a dependency.

**Actor:** Customer

**Feature Area:** Reservation requests

**Priority:** Must

**Dependencies:** US-06 ([#8](https://github.com/OmarTibi/Softwear-Engneering/issues/8))

## [US-12 — Submit Reservation Request](https://github.com/OmarTibi/Softwear-Engneering/issues/14)

### User Story

As a customer, I want to submit a reservation request so that the provider can review my requested booking.

### Acceptance Criteria

- Given: I am signed in and have selected a valid date or appointment time
- When: I submit the request
- Then: the request is saved and a confirmation is displayed

### INVEST Note

One request-submission outcome; testable from valid and invalid selections.

**Actor:** Customer

**Feature Area:** Reservation requests

**Priority:** Must

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3)), US-11 ([#13](https://github.com/OmarTibi/Softwear-Engneering/issues/13))

## [US-13 — View Reservation Requests](https://github.com/OmarTibi/Softwear-Engneering/issues/15)

### User Story

As a customer, I want to view my reservation requests so that I can follow their status.

### Acceptance Criteria

- Given: I am signed in and have submitted requests
- When: I open My Requests
- Then: I see my requests and their current statuses

### INVEST Note

Read-only request list; independently testable after request creation.

**Actor:** Customer

**Feature Area:** Reservation requests

**Priority:** Must

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3)), US-12 ([#14](https://github.com/OmarTibi/Softwear-Engneering/issues/14))

## [US-14 — Add a Service Listing](https://github.com/OmarTibi/Softwear-Engneering/issues/16)

### User Story

As a provider, I want to add a service listing so that customers can discover what I offer.

### Acceptance Criteria

- Given: I am signed in with provider access
- When: I enter the required listing information and save it
- Then: the listing is stored and a success message is shown

### INVEST Note

Focused create-listing flow; role access is a dependency.

**Actor:** Provider

**Feature Area:** Manage services

**Priority:** Must

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3))

## [US-15 — Edit Service Details](https://github.com/OmarTibi/Softwear-Engneering/issues/17)

### User Story

As a provider, I want to edit my service details so that the information shown to customers stays accurate.

### Acceptance Criteria

- Given: I own an existing listing
- When: I update its permitted details and save
- Then: the listing displays the updated information

### INVEST Note

Focused update flow; ownership check is testable.

**Actor:** Provider

**Feature Area:** Manage services

**Priority:** Must

**Dependencies:** US-14 ([#16](https://github.com/OmarTibi/Softwear-Engneering/issues/16))

## [US-16 — Manage Appointment Availability](https://github.com/OmarTibi/Softwear-Engneering/issues/18)

### User Story

As a provider, I want to add or update available appointment times so that customers can request suitable times.

### Acceptance Criteria

- Given: I manage a listing
- When: I add or change its available times and save
- Then: the updated availability is stored and displayed for that listing

### INVEST Note

Single availability-management outcome; testable by checking saved slots.

**Actor:** Provider

**Feature Area:** Manage services

**Priority:** Must

**Dependencies:** US-14 ([#16](https://github.com/OmarTibi/Softwear-Engneering/issues/16))

## [US-17 — View Incoming Reservation Requests](https://github.com/OmarTibi/Softwear-Engneering/issues/19)

### User Story

As a provider, I want to view incoming reservation requests so that I can review customer requests.

### Acceptance Criteria

- Given: I am signed in as a provider
- When: I open incoming requests
- Then: I see requests associated with my listings

### INVEST Note

Focused provider request list; depends on listing ownership and request data.

**Actor:** Provider

**Feature Area:** Requests and account tools

**Priority:** Must

**Dependencies:** US-14 ([#16](https://github.com/OmarTibi/Softwear-Engneering/issues/16)), US-12 ([#14](https://github.com/OmarTibi/Softwear-Engneering/issues/14))

## [US-18 — Save a Listing to Favorites](https://github.com/OmarTibi/Softwear-Engneering/issues/20)

### User Story

As a customer, I want to save a listing to favorites so that I can find it again later.

### Acceptance Criteria

- Given: I am signed in and viewing a listing
- When: I choose Add to Favorites
- Then: the listing is saved to my favorites

### INVEST Note

Small save action; independently testable.

**Actor:** Customer

**Feature Area:** Requests and account tools

**Priority:** Should

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3)), US-06 ([#8](https://github.com/OmarTibi/Softwear-Engneering/issues/8))

## [US-19 — View and Update Profile](https://github.com/OmarTibi/Softwear-Engneering/issues/21)

### User Story

As a customer, I want to view and update my profile so that my account information stays current.

### Acceptance Criteria

- Given: I am signed in
- When: I open my profile and save valid editable details
- Then: the updated details are displayed

### INVEST Note

Focused profile update; testable with permitted profile fields.

**Actor:** Customer

**Feature Area:** Requests and account tools

**Priority:** Should

**Dependencies:** US-02 ([#3](https://github.com/OmarTibi/Softwear-Engneering/issues/3))

## [US-20 — Receive Reservation Notifications](https://github.com/OmarTibi/Softwear-Engneering/issues/22)

### User Story

As a user, I want to receive notifications about relevant reservation activity so that I do not miss important updates.

### Acceptance Criteria

- Given: a relevant reservation event occurs and notifications are enabled
- When: the event is processed
- Then: an appropriate notification is made available to the user

### INVEST Note

Single notification outcome; can be deferred without blocking core booking requests.

**Actor:** User

**Feature Area:** Requests and account tools

**Priority:** Nice-to-have

**Dependencies:** US-12 ([#14](https://github.com/OmarTibi/Softwear-Engneering/issues/14)), US-13 ([#15](https://github.com/OmarTibi/Softwear-Engneering/issues/15))
