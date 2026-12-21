# Bookin Sprint 2 Retrospective

[Review and test evidence](sprint-2-review.md) · [Project board](https://github.com/users/OmarTibi/projects/1)

## What went well?

- Six stories shipped through six focused pull requests. Each completed issue links to a specific change in the review.
- The guest walkthrough tested all four filters together. Returning from details preserved the search, and a stricter rating produced the expected empty state.
- All 44 local tests passed. Local line coverage reached 90.96%, above the 70% CI requirement.

## What did not go well?

- The milestone was assembled after implementation. Without original estimates, the team cannot compare delivered points with planned capacity.
- Team agreement was reported at closeout. The merged feature PRs lacked a recorded peer approval, making feedback difficult to trace.
- Local Flutter setup and coverage files appeared alongside feature changes, increasing the chance of including unrelated files.

## What should change in Sprint 3?

These actions are proposed for team agreement. The roles and checkpoints below are recommendations.

| Action | Suggested owner | Checkpoint and evidence |
| --- | --- | --- |
| Create the milestone and record estimates before coding. | Scrum Master and developers | At planning close, every selected issue has a milestone and an agreed estimate. |
| Request a teammate review before merging each feature. | PR author and reviewer | Before merge, the PR shows a review and any follow-up fixes. |
| Check the staged file list before committing. | Each developer | At each commit, only files relevant to the change are staged. |

At the next retrospective, compare the number of estimated stories with the selected scope and count how many feature PRs received a review before merge.
