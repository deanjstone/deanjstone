# Dean S.

I build the systems that let coding agents do real engineering work without someone watching each step: the loop that hands them work, the guardrails that stop unsafe actions, their memory, the CI runners and the console where I approve what ships.

**I am open to work.** To get in touch, [open an issue on this repo](https://github.com/deanjstone/deanjstone/issues/new). Issues are public, so leave out anything private.

## Handbook

- [How the loop works](handbook/how-the-loop-works.md)
- [The rules and their reasons](handbook/rules.md)
- [The numbers](handbook/numbers.md)

## Repositories

This work is being published one repository at a time. A name becomes a link when its repository lands.

| Repository | Call sign | What it is |
|---|---|---|
| `agent-loop` | Aquila | The orchestrator loop: takes issues from a backlog, runs one agent per issue and checks the result before closing it |
| `agent-guardrails` | Aegis | Hooks that block unsafe agent actions, such as ungated deploys, unverified claims and leaked values |
| `agent-memory` | Mnemosyne | Long-term memory for coding agents |
| `jit-runners` | Hermes | Just-in-time self-hosted CI and deploy runners |
| `ops-console` | Panoptes | One web app for status, health and deploy approvals |
| `apps` | Agora | Web apps and an email inbox service |
| `machine-room` | Forge | Harness configuration, host setup and service definitions |
| `skills` |  | Reusable agent skills, authored and imported at pinned versions |
| `frontend` |  | Shared component registry and design tokens |
| `wiki` |  | Repository documentation generator, a fork of [openwiki](https://github.com/langchain-ai/openwiki) |
| `deanjstone` |  | This profile and handbook |

Built and run on Linux and WSL2. Licensed [Apache-2.0](LICENSE).
