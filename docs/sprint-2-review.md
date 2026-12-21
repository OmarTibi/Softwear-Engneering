# Bookin Sprint 2 Review

**Goal achieved.** Guests can find published services without signing in, compare options by price and rating, and open details without losing their filters.

[Milestone](https://github.com/OmarTibi/Softwear-Engneering/milestone/2) · [Board](https://github.com/users/OmarTibi/projects/1) · [CI run #48](https://github.com/OmarTibi/Softwear-Engneering/actions/runs/50704360509)

The milestone was reconstructed after implementation. All six issues are closed and marked Done on Bookin – Project Board. The project owner confirmed milestone closure. The planning document records delivered scope. Original estimates and Sprint 2 velocity are unconfirmed.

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

## Feedback and decisions

The project owner reported team agreement on the delivered work and explicitly accepted the existing offer cards. Each [card](../lib/screens/public_listings_screen.dart) shows the service name and description, with price and rating when available. Selecting it opens the details and photos. No card redesign carries over to Sprint 3.

This feedback records the owner's confirmation. No individual GitHub approvals were recorded for PRs #27–32 at review time.

## Backlog impact

Search and price and rating filters shipped ahead of the proposal schedule. Exclude those three completed stories from Sprint 3 planning. Reconsider favorites ([US-18](https://github.com/OmarTibi/Softwear-Engneering/issues/20)) with the remaining backlog before selecting the next goal.

After Sprint 2 closed, [US-04](us-04-recovery.md) moved from the backlog to completed through PR #37. Sprint 1 had temporarily deferred it. The six-story milestone and both sprint totals remain unchanged. See the [Sprint 2 retrospective](sprint-2-retrospective.md) for process improvements.
