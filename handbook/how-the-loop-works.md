# How the loop works

Coding agents take work from a GitHub backlog, do it in isolation and report back. A separate agent session checks the report. I make the decisions and approve the deploys.

## The parts

| Part | Job |
|---|---|
| Backlog | GitHub issues. Labels give each one a priority wave, a mode and a type |
| Orchestrator | A scheduled or woken agent session that fills worker slots and verifies closes |
| Worker | One agent session on one issue, in its own git worktree, in one repository |
| State service | A small SQLite database behind typed tools: slots, leases and the ledger |
| Owner chat | The one thread where I give direction and answer questions |

## One issue, start to finish

1. The issue is filed with a mode: `afk` if an agent can finish it alone, `hitl` if it needs me.
2. The orchestrator reads state fresh from GitHub and the state service, then starts a worker in a free slot.
3. The worker branches from `main`, works test-first where there is behaviour to test, and opens a draft pull request on its first push.
4. When every check on the head commit is green, the pull request is rebase-merged.
5. The worker writes a resolution on the issue and leaves it open.
6. The orchestrator checks the claims against GitHub (merged, tests, resolution) and only then closes the issue.

## When the loop needs me

A worker that hits a decision it cannot make puts the question on the issue and labels it for me. Its slot is freed for other work. My answer goes on the issue and the work resumes.

## Shipping

A merge to `main` deploys nothing. Production runs only from a `deploy` branch. The orchestrator marks a verified commit as ready, I approve it, `deploy` fast-forwards to that commit and the deploy workflow runs.

## Pacing

Model usage is limited, so the orchestrator watches both the short usage window and the weekly pace, and runs fewer workers when either is too high.
