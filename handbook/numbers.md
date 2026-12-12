# The numbers

Counted on 13 December 2026. Dates are UTC and inclusive. The counts cover every repository, public and private, under my personal account and my organisation, so a public search returns less. The token count is per machine, not per repository.

| Measure | Value | Date range | Source |
|---|---|---|---|
| Pull requests opened | 3,435 | 21 Mar to 11 Dec 2026 | GitHub search API (1) |
| Pull requests merged | 3,282 | 21 Mar to 11 Dec 2026 | GitHub search API (2) |
| Issues opened | 5,594 | 25 Mar to 11 Dec 2026 | GitHub search API (3) |
| Issues closed | 4,583 | 25 Mar to 11 Dec 2026 | GitHub search API (4) |
| Commits deployed | 654, across 13 repositories | 24 Oct to 11 Dec 2026 | GitHub Actions runs API (5) |
| Model tokens processed (input, output, cache writes) | 1.1 billion (1,140,193,753) | 9 May to 11 Dec 2026 | Measured with `ccusage` on 3 machines (6) |
| Model tokens in total (about 97% cache reads) | 40.9 billion (40,907,449,746) | 9 May to 11 Dec 2026 | Measured with `ccusage` on 3 machines (6) |
| Closed tickets filed as agent-only (`mode:afk`) | 82.1% (2,551 of 3,108) | 13 Oct to 11 Dec 2026 | GitHub search API (7) |

## How each was counted

Every search adds `user:deanjstone user:deanjstone-hl`.

1. `is:pr created:2026-01-01..2026-12-11`
2. `is:pr is:merged merged:2026-01-01..2026-12-11`. 3,051 of these are under my own account, which agents use; the rest are bots, mostly dependency updates.
3. `is:issue created:2026-01-01..2026-12-11`. Agents file issues under my account, so this count includes theirs.
4. `is:issue is:closed closed:2026-01-01..2026-12-11`. Includes issues closed as not planned.
5. `GET /repos/{owner}/{repo}/actions/runs?branch=deploy` for every repository. One "commit deployed" is a distinct repository and commit with at least one successful run of a workflow that deploys. Release, lint and test runs are left out.
6. `ccusage daily` on each of 3 machines, summed over UTC days. It reads the transcripts that coding agents keep locally. Processed tokens are input, output and cache writes. About 97% of the total is cache reads (context read again from the provider's cache). Deleted and unreadable transcripts are not counted, and the machines' records start on different dates.
7. `is:issue is:closed closed:2026-01-01..2026-12-11` with `label:mode:afk`, over the same search with `label:mode:afk,mode:hitl`. The first ticket closed with a mode label was on 13 October. 1,475 closed tickets have no mode label and are left out. This records how each ticket was filed, not whether I stepped in.

The counts include all my repositories, not only work done by the loop.
