# Bookin

Bookin is a digital booking platform built with Flutter (Dart), Material 3, Supabase Auth and PostgreSQL (Supabase).
Sprint 1 was administratively closed on **11 December 2026** at the Product Owner's direction (Software Engineering, Section 101). The closeout record is in [docs/sprint-1-plan.md](docs/sprint-1-plan.md) and [docs/project-board-report.md](docs/project-board-report.md).

| Sprint 1 item | What is implemented |
| --- | --- |
| EN-01 Project setup | Flutter/Material 3 shell, Supabase connection, this README, screen map below |
| US-01 Create account | Registration as **Customer** or **Provider**, validation, duplicate-email handling, linked `profiles` row |
| US-02 Sign in | Email + password sign-in, clear errors, session restore, account type shown on the placeholder screen |
| US-03 Sign out | Sign Out button ends the session and returns to the welcome screen |
| EN-02 CI | `.github/workflows/flutter-ci.yml` (lint, test, build). [Verified in Sprint 1 run #30](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48676162637) |

Not in Sprint 1: password reset (US-04), listings, search, reservations, provider tools, favorites, notifications.

## Password reset request (US-04)

[Issue #6](https://github.com/OmarTibi/Softwear-Engneering/issues/6) was temporarily
deferred from Sprint 1 and stayed in the backlog throughout Sprint 2. The team
implemented the request flow after Sprint 2. Both closed sprint records retain
their original scope. [PR #37](https://github.com/OmarTibi/Softwear-Engneering/pull/37) closed issue #6.
[Run #63](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50848682212) passed on main.
The updated [planning record](docs/Bookin_Sprint2_Planning.docx) and
[work report](docs/Bookin_Sprint2_Work_Report.docx) document US-04 separately.

Open **Sign in → Forgot password?**, enter the registered email and choose
**Send reset instructions**. Bookin reuses the email entered on the sign-in
screen. After Supabase accepts the request, a neutral confirmation appears.
The user stays signed out and can return to sign-in. Invalid addresses are
blocked locally. Failed requests allow retry.

For the local web recovery test, add `http://localhost:53928/` to Supabase
Authentication → URL Configuration → Redirect URLs. Run Flutter with
`--web-port=53928` and the normal environment file. Open that exact origin.
Request a fresh link and open it in the same browser profile on this computer.
The PKCE verifier stays in that browser. A missing verifier or expired link
requires a new request. Never share the link or put it in test logs.

After the recovery code exchange, enter and confirm a new password, choose
**Update password**, then **Sign out** and sign in with the new password.
The live request returned HTTP 200, the app displayed confirmation and the
tester confirmed email delivery. See the [US-04 verification record](docs/us-04-recovery.md)
for the remaining live password change and sign-in checks.

## Sprint 2 · Browse services (US-05)

Apply [the listings migration](supabase/migrations/20261217000100_public_listings.sql)
to the target Supabase project before testing. In a test project, add two rows
to `public.listings` with distinct titles. Set `is_published` to true for one
and leave the other as a draft. Open **Browse services** from Welcome while
signed out. Only the published title should appear. Verify the same result
through an anonymous API read without a publication filter to check RLS.

## Sprint 2 · Service details (US-06)

From Welcome or the signed-in home screen, choose **Browse services** and tap
a listing to read its full description. Back returns to the list.
Apply [the details migration](supabase/migrations/20261218000100_listing_details.sql)
after US-05 to enable optional fields. Test a published listing with two public
HTTPS links in `photo_urls`, a `price` and three-letter uppercase `currency`,
and a `rating` from 0 to 5. Check both gallery controls and confirm a second
listing without these fields hides them. The published-only policy still applies.

## Sprint 2 · Browse listing categories (US-07)

Apply [the category migration](supabase/migrations/20261220000100_listing_categories.sql)
after US-06. Set `category` to **Tours** on the demo walk and **Photography**
on the studio session. Keep the pottery workshop unpublished with **Crafts**.
Open **Browse services** and check that only Tours and Photography appear as
categories. Select each one, open a service and go back to the filtered list.
**All services** restores every published listing, including uncategorized ones.
The filter stays hidden until at least one published listing has a category.

## Sprint 2 · Search listings by text (US-08)

Open **Browse services** and submit a partial name or description with the
search icon or keyboard. Search ignores case and surrounding spaces and runs
on the published listings already loaded for the selected category.
Try **portrait** under **Tours** to see the no-match message. Switch to
**All services** to find the studio session. Clear the query to restore the
list for the active category. No additional database migration is needed.

## Sprint 2 · Filter listings by price (US-09)

In **Browse services**, choose **Price range**, enter either or both bounds
and select **Apply**. Both endpoints count. With the demo data, USD 25–50
should show only the walking tour. USD 30–50 should show no results.
The filter uses the chosen currency without conversion and hides unpriced
services while active. Clear it with the × to keep your search and category.
This uses the US-06 price fields and requires no new migration.

## Sprint 2 · Filter listings by rating (US-10)

In **Browse services**, select **Rating** and choose a minimum rating.
A listing at the minimum qualifies. Lower and unrated listings are hidden
while the filter is active. Clear the rating filter to include them again.
The filter works together with search, category and price range.

[Planning](docs/Bookin_Sprint2_Planning.docx) · [Work report](docs/Bookin_Sprint2_Work_Report.docx) · [Sprint review](docs/sprint-2-review.md) · [Retrospective](docs/sprint-2-retrospective.md)

### Sprint 2 evidence

[Run #54](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50709733693)
passed formatting, analysis, the 70% coverage gate and the Android debug build
on `main` at `4b6a825` after PR #34. The earlier
[feature run #48](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50704360509)
passed after PR #32. A clean local test of that feature revision passed
44 tests with 90.96% line coverage (503/553).

The [closed milestone](https://github.com/OmarTibi/Softwear-Engneering/milestone/2?closed=1)
tracks all six delivered stories. The project owner accepted the existing offer cards.

Screenshots: [Guest listings](docs/sprint-2-listings.png) · [Tour details](docs/sprint-2-details.png) · [Closed issues](docs/sprint-2-milestone.png) · [CI results](docs/sprint-2-ci.png)

## Screen map

```
Sign in ──> Forgot password? ──> Request confirmation
Recovery link ──> New password ──> Sign out ──> Sign in
Welcome or signed-in home ──> Browse services ──> Service details
Welcome ──> Create account ──(success)──> Signed-in placeholder ──(Sign out)──> Welcome
   │               ▲  │
   └──> Sign in ───┘  └──(success)──────> Signed-in placeholder
```

`AuthGate` (lib/screens/auth_gate.dart) builds the signed-in screen only when a session exists, so a signed-out
user can never reach protected content.

## Requirements

- Flutter SDK (stable channel) with Dart 3.3 or newer - run `flutter doctor` and fix what it reports
- A free Supabase project (https://supabase.com)
- For mobile: an Android emulator/device or an iOS simulator; for the quickest start use Chrome (web)

## Setup

1. **Generate the native platform folders** (they are not stored in the zip, so they always match your Flutter version).
   From the project folder run once:

   ```bash
   flutter create --project-name bookin --org com.bookin --platforms=android,ios,web .
   ```

   This adds `android/`, `ios/` and `web/`. It does not replace the files in `lib/` or `test/`.

2. **Set up the database.** In a new Supabase project, run [the initial profiles and auth migration](supabase/migrations/20261211000100_initial_profiles_and_auth.sql) in the SQL Editor. It creates `public.profiles`, enables row-level security, grants authenticated users permission to read their own profile, and creates a profile when a user signs up.

   For an existing Bookin project, compare the live table and constraints, RLS policies, grants, signup trigger, and existing profile rows with the migration before applying database changes. Resolve differences and check for missing profiles for users created before the trigger.


3. **Optional but easiest for development:** in Supabase open *Authentication > Providers > Email* and turn off
   *Confirm email*. The app also works with confirmation on: it then asks the user to confirm the email and sign in.

4. **Use the Bookin Supabase client configuration.** The tracked `env.example.json` contains this project's URL and client-safe Publishable Key. Copy it to your local ignored file:

   ```bash
   cp env.example.json env.json      # Windows PowerShell: Copy-Item env.example.json env.json
   ```

   The app reads `SUPABASE_URL` and `SUPABASE_PUBLISHABLE_KEY` using
   `--dart-define-from-file=env.json`. The Publishable Key is intended for client apps;
   it is not a database authorization policy. Keep Row Level Security (RLS) enabled and
   review policies before storing real user data. The local `env.json` is git-ignored.
   **Never put a Supabase Secret/service_role key in Flutter or commit one to GitHub.**

5. **Install packages and check the code:**

   ```bash
   flutter pub get
   dart format lib test
   flutter analyze --no-fatal-infos
   flutter test
   ```

## Run

```bash
flutter run -d chrome --dart-define-from-file=env.json      # web
flutter run --dart-define-from-file=env.json                # connected device or emulator
```

If the keys are missing, the app shows a "Supabase is not configured" screen instead of crashing.

## Manual acceptance checklist (Sprint 1)

The Product Owner confirmed on 11 December 2026 that the Customer account flow was manually tested and worked. The Provider profile verification is recorded in [Issue #1](https://github.com/OmarTibi/Softwear-Engneering/issues/1). No new tests were run during closeout.

The following checklist remains a reusable setup/acceptance guide:

1. Open the app: the welcome screen appears.
2. *Create account*: submit empty fields -> validation messages appear.
3. Use a password like `abc` -> "at least 8 characters"; `abcdefgh` -> "at least one number"; `abcdefg1` -> "at least one uppercase letter".
4. Register as **Customer** with a valid email and password such as `Bookin2026` -> success message and the signed-in screen shows *Account type: Customer*.
5. Sign out -> back to the welcome screen. Register again with the same email -> "already registered" error.
6. Register a second account as **Provider** -> signed-in screen shows *Account type: Provider*.
7. Sign in with a wrong password -> "Incorrect email or password." and no protected content.
8. Sign in with a correct password -> signed-in screen. Close and reopen the app -> the session is restored.
9. In Supabase *Table Editor > profiles*: one row per account with the right `account_type`, and no password column.

## Project structure

```
lib/
  main.dart                      entry point, Supabase initialisation
  app.dart                       MaterialApp, Material 3 theme
  config/app_config.dart         reads SUPABASE_URL / SUPABASE_PUBLISHABLE_KEY (--dart-define)
  auth/                          AuthRepository interface, Supabase implementation, validators, models
  screens/                       welcome, register, login, signed-in placeholder, auth gate, config error
  widgets/auth_layout.dart       shared page layout
supabase/migrations/             versioned database setup, including profiles, RLS, grants, and signup trigger
test/                            validator tests + widget tests using a fake AuthRepository
.github/workflows/flutter-ci.yml GitHub Actions: lint -> test -> build
```

## Testing

Tests follow Arrange-Act-Assert and use an in-memory fake instead of Supabase, so they run offline:

```bash
flutter test --coverage
```

Project target: at least 70% coverage (Proposal, Section 9).

## CI/CD (EN-02)

[Flutter CI](.github/workflows/flutter-ci.yml) runs on pushes, pull requests, and manual dispatch from GitHub Actions. It caches the Flutter SDK and Dart pub dependencies. The jobs run in order using `needs`:

1. **Lint** checks formatting with `dart format --output=none --set-exit-if-changed lib test` and runs `flutter analyze --no-fatal-infos`.
2. **Test** runs `flutter test --coverage` and enforces a minimum of **70% line coverage** using `coverage/lcov.info`.
3. **Build** uses Java 17 to build a debug Android APK with `flutter build apk --debug`.

The workflow requires no custom GitHub Actions secrets. Tests use an in-memory auth repository and the debug build compiles without connecting to Supabase. Keep local Supabase settings in the ignored `env.json`.

[Sprint 1 run #30](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48676162637) on `main` passed all three jobs, including **32 tests** and **89.1% line coverage (254 of 285 lines)**. It ran after [PR #26](https://github.com/OmarTibi/Softwear-Engneering/pull/26) merged. Earlier evidence includes [Run #20](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48667809830) and [PR Run #19](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/48665777740). See the [updated CI evidence](docs/flutter-ci-run-2.md) and the saved [initial GitHub Actions screenshot](docs/flutter-ci-run-2.png). Run #30 is historical evidence; no CI run was started during closeout.

## Release note

For a **release** Android build, add `<uses-permission android:name="android.permission.INTERNET"/>` to
`android/app/src/main/AndroidManifest.xml` (debug builds already have it).

## Git workflow

GitHub Flow: keep `main` stable, one short feature branch per story (`feature/us-01-registration`, ...), pull request,
at least one review, then merge. Never commit `env.json` or any Supabase Secret/service_role key. The Publishable Key in
`env.example.json` is a client key; it must be paired with correctly configured RLS and database policies.
