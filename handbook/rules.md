# The rules and their reasons

Agents follow written instruction files. These are the rules that matter most, rewritten for a public reader. Hooks and CI jobs enforce some of them; the rest are written instructions.

## Isolation

| Rule | Reason |
|---|---|
| Agents never edit the checkout used for deploys; each task gets its own git worktree | Parallel agents collide in a shared checkout, and live configuration is linked to it |
| One session works in one repository | It keeps review scope and the damage from a mistake small |
| Assume something else is writing at the same time: re-read before a large change | Another session can change shared state between a read and a write |

## Proof

| Rule | Reason |
|---|---|
| Check the effect, not the exit code | Hooks, syncs and dry runs can report success and do nothing |
| A worker's "done" is a claim; a second session verifies it | The author of a change is the worst judge of whether it landed |
| Workers do not close their own issues | Closing is the verification step, so it belongs to the verifier |
| An empty or capped search result is not proof of absence | A partial read reported as clean hides real problems |
| An error on a write does not prove it failed: read the target before retrying | A blind retry creates duplicates |
| Test first for new behaviour | A test written after the code tends to confirm what the code already does |

## Keeping main healthy

| Rule | Reason |
|---|---|
| All changes go through a branch and a pull request | Checks run before the change lands, not after |
| A red CI run is fixed or diagnosed before any other work | Failures stack up and hide each other |
| A red `main` is reverted first, then redone | A broken base blocks every other worker |
| Deferred work becomes an issue immediately | A note in a chat session is lost when the session ends |

## People keep the dangerous switches

| Rule | Reason |
|---|---|
| Only I approve a deploy | It is the one point where the outside world changes |
| Live changes need my approval of the exact command | A general "yes" drifts to cover actions I never saw |
| Force pushes, unusual merges and bulk operations need explicit confirmation | They are hard to undo |

## Secrets and public text

| Rule | Reason |
|---|---|
| Secrets live in a secrets manager and are read by name | A value in a tree or a transcript must be treated as exposed |
| Every public tree is scanned before it is pushed | Addresses and identifiers slip into examples and logs |
| Public text holds no personal or live-operations detail | A scanner catches patterns, not prose, so this one is a writing rule |
