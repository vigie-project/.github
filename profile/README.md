# Vigie

**Vigie** (working name) is a modular server administration panel, sold by subscription. It manages services, scheduled
tasks, databases, backups, logs and reverse proxies on one server or on a fleet, from one interface, one command line
and one API.

It is built **spec first** and with security as a rule, not a feature: the panel acts as a quasi-root on its customers'
servers, so every action goes through one audited runner, no command is ever run through a shell, and secrets are never
written in clear.

## What it is

- **One binary**: a Go back (hub, agent, CLI and free modules) and a Vue 3 front embedded in it.
- **Modular**: modules by function (services, scheduler, database, storage, logs, proxy, ...), drivers by technology.
- **Self-hosted first**: one-command install, no prerequisite, configuration in plain files you can edit by hand.
- **Fleet ready**: a hub and agents, to administer several servers at any host.

## Repositories

| Repository | Role |
| --- | --- |
| [`vigie-core`](https://github.com/vigie-project/vigie-core) | The product: specs (source of truth), decisions journal and code |
| [`vigie-repo-template`](https://github.com/vigie-project/vigie-repo-template) | Template used for every new repository of the organization |
| [`.github`](https://github.com/vigie-project/.github) | Organization defaults: templates, workflow, reusable CI, labels |

## Status

Early stage: the specs are being written and validated, there is no product code yet. The licence of the core is not
chosen yet.

## Contributing

Work goes through tickets: one ticket, one pull request. Read the
[workflow](https://github.com/vigie-project/.github/blob/main/docs/workflow-tickets.md) and
[`CONTRIBUTING.md`](https://github.com/vigie-project/.github/blob/main/CONTRIBUTING.md). Report a vulnerability through
GitHub private vulnerability reporting, see [`SECURITY.md`](https://github.com/vigie-project/.github/blob/main/SECURITY.md).
