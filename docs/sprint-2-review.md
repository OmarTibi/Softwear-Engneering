# Sprint 2 review and retrospective

[Milestone](https://github.com/OmarTibi/Softwear-Engneering/milestone/2) · [Board](https://github.com/users/OmarTibi/projects/1) · [CI run #48](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50704360509)

The milestone was reconstructed after implementation. All six issues are closed and marked Done on the shared board, which still carries the Sprint 1 title. The planning document records delivered scope. Original estimates and Sprint 2 velocity are unconfirmed.

## Delivery record

| Story | Issue | Merged PR |
| --- | --- | --- |
| US-05 Public listings | [#7](https://github.com/OmarTibi/Softwear-Engneering/issues/7) | [#27](https://github.com/OmarTibi/Softwear-Engneering/pull/27) |
| US-06 Details | [#8](https://github.com/OmarTibi/Softwear-Engneering/issues/8) | [#28](https://github.com/OmarTibi/Softwear-Engneering/pull/28) |
| US-07 Categories | [#9](https://github.com/OmarTibi/Softwear-Engneering/issues/9) | [#29](https://github.com/OmarTibi/Softwear-Engneering/pull/29) |
| US-08 Text search | [#10](https://github.com/OmarTibi/Softwear-Engneering/issues/10) | [#30](https://github.com/OmarTibi/Softwear-Engneering/pull/30) |
| US-09 Price range | [#11](https://github.com/OmarTibi/Softwear-Engneering/issues/11) | [#31](https://github.com/OmarTibi/Softwear-Engneering/pull/31) |
| US-10 Minimum rating | [#12](https://github.com/OmarTibi/Softwear-Engneering/issues/12) | [#32](https://github.com/OmarTibi/Softwear-Engneering/pull/32) |

## Reproduce the guest demo

On the configured web app, browse without signing in. With the demo data used for this check, the tour (USD 25, 4.8) and studio (USD 75, 4.6) appeared. The pottery draft was absent.

1. Search for **markets**, select **Tours**, set **USD 20–50** and choose **4.7+**. Only Old City Walking Tour appeared.
2. Open the tour. Photo controls, description, price and rating appeared. Returning preserved the filters.
3. Change the rating to **5.0+**. The empty state appeared.

The UI observations cover guest browsing. They do not independently establish database access controls.

On a clean export of main at `3640b7e`, formatting checked 25 files without changes. `flutter analyze --no-fatal-infos` passed with 15 informational findings. `flutter test --coverage` passed 44 tests. Local line coverage was 503/553 (90.96%). The hosted run passed its 70% gate and built the Android debug APK.

## Review decisions still needed

- A teammate should record who reviewed PRs #27–32, when, and any follow-up findings. No GitHub approvals were recorded at the time of review.
- The Product Owner should demo the flow and record acceptance or specific changes. Cards in [the listings screen](../lib/screens/public_listings_screen.dart) show title, description and available price and rating. Photos open with details. Confirm whether this satisfies the proposal's offer cards.
- Record actual contributors, feedback and any carryover during the review.

## Retrospective agenda

The combined filters worked together. Missing original estimates and review records made closeout harder. Discuss estimating before development and requesting review before merge. Record the team's chosen action, owner and follow-up date after the meeting.

## Approval status

Team review and product acceptance remain pending.
